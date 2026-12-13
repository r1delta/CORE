// Defuse: the game mode "bb", Titanfall Online's Demolition (its scripts call it Big Brother).
//
// Round based with one life per round; the teams switch sides at half time. The attackers plant a bomb at one of two
// sites by hacking the site's panel (a prop_bigbrother_panel, an entity of the engine) with the data knife. The bomb goes
// off BB_EXPLO_TIME seconds later unless a defender defuses it by hacking the panel back.
//
// A round goes to
//   the attackers when the bomb goes off, or when every defender is dead
//   the defenders when the bomb is defused, when every attacker is dead and no bomb is planted, or when the round time
//                 runs out with no bomb planted
//
// A panel is on the defenders' team until a bomb is planted at it, then on the attackers' team; a Pilot can only hack a
// panel of the enemy team. The other site's panel is on no team once a bomb is planted.
//
// The mode runs on Nest, the map made for it: its two panels are in the map, each with a heavy turret (npc_turret_mega_bb)
// that guards it for the defenders and changes sides with its panel, a camera outside the site's building to watch the
// bomb go off from (panel_cam10, panel_cam20) and a point for the explosion's effect (out_A, out_B).

const BB_EXPLO_TIME = 60.0				// seconds from planting the bomb to the explosion
const BB_EXPLO_CHARGE_TIME = 0.7		// the charge sound plays this long before the explosion
const BB_PANEL_HACK_TIME = 4.0			// seconds of data knife to plant or defuse
const BB_PANEL_HACK_TIME_FAST = 3.0		// the same with the Icepick kit
const BB_EXPLO_RADIUS = 2100
const BB_EXPLO_DAMAGE = 15000
const BB_EXPLO_DAMAGE_TITAN = 20000

function main()
{
	// The bomb goes off with the effect of a Titan's nuclear core, as the panel of Titanfall Online's Titan Rush does.
	// Titanfall Online's own effect for this mode ("building_exp") needs particle files and materials this game lacks.
	PrecacheParticleSystem( TITAN_NUCLEAR_CORE_FX_3P )

	Assert( !GetCinematicMode(), "Cannot play bb in cinematic mode" )

	RegisterSignal( "StopProgress" )
	RegisterSignal( "StopHacking" )

	SetRoundWinningKillEnabled( false )

	level.nv.attackingTeam = TEAM_IMC
	level.nv.eliminationMode = eEliminationMode.Pilots

	DisableDropshipSpawnForTeam( TEAM_IMC )
	DisableDropshipSpawnForTeam( TEAM_MILITIA )

	SetRoundBased( true )
	SetSwitchSidesBased( true )
	FlagSet( "ForceStartSpawn" )

	AddCallback_GameStateEnter( eGameState.Prematch, BBPrematchStart )
	AddCallback_GameStateEnter( eGameState.SwitchingSides, BBSwitchingSidesEnter )
	AddCallback_GameStateEnter( eGameState.Playing, BBPlayingStart )
	AddCallback_GameStateEnter( eGameState.WinnerDetermined, BBWinnerDeterminedStart )
	AddCallback_GameStateEnter( eGameState.Epilogue, BBEpilogueStart )

	AddSpawnCallback( "prop_bigbrother_panel", OnBigBrotherPanelSpawn )

	file.hackedPlayer <- null
	file.panels <- []
	file.bigBrotherPanelNames <- [ "bb_panel_a", "bb_panel_b" ]

	level.nv.BigbrotherPanelHacked = false
	level.nv.HackedBigbrotherPanelIndex = 0
	level.nv.BigBrotherPanelExplosion = false
}

function EntitiesDidLoad()
{
	// the riff settings are applied after main() and reset this, so set it again
	level.nv.eliminationMode = eEliminationMode.Pilots

	level.evacEnabled = false

	SetupAssaultPointKeyValues()

	Assert( file.panels.len() == 2, GetMapName() + " has " + file.panels.len() + " bomb sites, Defuse needs 2" )
}

function BBPlayingStart()
{
	FlagClear( "ForceStartSpawn" )

	foreach ( guy in GetPlayerArray() )
		Remote.CallFunction_NonReplay( guy, "ServerCallback_GameModeAnnouncement" )
}

function BBPrematchStart()
{
	FlagSet( "ForceStartSpawn" )
	ClearTeamEliminationProtection()

	// the defenders win a round that ends with no bomb planted
	FlagSet( "DefendersWinDraw" )

	local defendingTeam = GetOtherTeam( level.nv.attackingTeam )
	local players = GetPlayerArray()

	foreach ( player in players )
	{
		player.titansBuilt = 0
		player.s.respawnCount = 0
	}

	if ( players.len() )
		players[0].OnBBPrematchStart( defendingTeam )

	foreach ( guy in players )
	{
		guy.ResetObserverModeStaticPosition()
		guy.ResetObserverModeStaticAngles()

		Remote.CallFunction_NonReplay( guy, "ServerCallback_GameModeAnnouncement" )
		Remote.CallFunction_Replay( guy, "SCB_BBPreMatchStart" )
	}

	foreach ( panel in file.panels )
	{
		panel.SetTeam( defendingTeam )
		panel.SetUsable()
		panel.SetUsableByGroup( "enemies pilot" )
		panel.SetUsePrompts( "#BB_PROMPT_PLANT", "#BB_PROMPT_PLANT" )
		panel.Minimap_AlwaysShow( TEAM_IMC, null )
		panel.Minimap_AlwaysShow( TEAM_MILITIA, null )

		panel.SetBBPanelEstimatedHackingTime( 0 )
		panel.SetBBPanelStartHackingTime( 0 )
		panel.SetBBPanelInProgress( false )
		panel.SetOtherPanelHacked( false )

		// stops the countdown of a bomb the last round left
		panel.Signal( "StopProgress" )

		foreach ( guy in players )
		{
			Remote.CallFunction_Replay( guy, "ServerCallback_BBPanelRefresh", panel.GetEncodedEHandle() )
			Remote.CallFunction_Replay( guy, "ServerCallback_BBPanelHud_Visible", panel.GetEncodedEHandle(), true )
		}
	}

	level.nv.BigbrotherPanelHacked = false
	level.nv.HackedBigbrotherPanelIndex = 0
	level.nv.BigBrotherPanelExplosion = false

	file.hackedPlayer = null

	// the sites' turrets guard them for the defenders
	foreach ( turret in GetNPCArrayByClass( "npc_turret_mega_bb" ) )
	{
		local newTurret = ReplaceDeadBBTurret( turret )
		thread CaptureBBTurret( newTurret, defendingTeam )
	}
}

function BBSwitchingSidesEnter()
{
	DisableDropshipSpawnForTeam( TEAM_MILITIA )
	DisableDropshipSpawnForTeam( TEAM_IMC )
}

function BBWinnerDeterminedStart()
{
	foreach ( guy in GetPlayerArrayOfTeam( level.nv.attackingTeam ) )
		Remote.CallFunction_Replay( guy, "SCB_BBPanelHackingEnd" )
}

// everyone is back in the game for the winner screen
function BBEpilogueStart()
{
	foreach ( player in GetPlayerArray() )
	{
		if ( IsAlive( player ) )
			continue

		if ( !IsPlayerEliminated( player ) )
			continue

		ClearPlayerEliminated( player )
		DecideRespawnPlayer( player )
	}
}

function BigBrother_UseSuccessPanel( panel, player )
{
	local panelTeam = panel.GetTeam()
	if ( panelTeam == TEAM_UNASSIGNED )
		return

	if ( panelTeam == level.nv.attackingTeam )
		DefenderHacksPanel( panel, player )
	else
		AttackerHacksPanel( panel, player )
}

// a hack that was given up: the other site is open again
function BigBrother_UseFailPanel( panel, player )
{
	if ( player.GetTeam() != level.nv.attackingTeam )
		return

	// a bomb is planted, and the other site stays closed: a second attacker gave up his hack of the planted panel's twin
	if ( level.nv.BigbrotherPanelHacked )
		return

	foreach ( other in file.panels )
	{
		if ( other == panel )
			continue

		other.SetTeam( GetOtherTeam( level.nv.attackingTeam ) )
		other.SetUsable()
	}
}

// while an attacker plants at one site nobody can plant at the other
function BigBrother_UseStartPanel( panel, player )
{
	if ( player.GetTeam() != level.nv.attackingTeam )
		return

	foreach ( other in file.panels )
	{
		if ( other == panel )
			continue

		other.UnsetUsable()
	}
}

function AttackerHacksPanel( panel, player )
{
	Assert( player.GetTeam() == level.nv.attackingTeam, "Player of team " + player.GetTeam() + " used panel when it was on his team!" )

	if ( level.nv.BigbrotherPanelHacked )
		return

	// a hack that ends after the round was decided plants nothing
	if ( !GamePlayingOrSuddenDeath() )
		return

	// the round's clock now counts down to the explosion
	JumpTimeLimit( BB_EXPLO_TIME )

	panel.SetTeam( level.nv.attackingTeam )
	panel.SetUsableByGroup( "enemies pilot" )
	panel.SetUsePrompts( "#BB_PROMPT_DEFUSE", "#BB_PROMPT_DEFUSE" )

	foreach ( other in file.panels )
	{
		if ( other == panel )
			continue

		other.UnsetUsable()
		other.Minimap_Hide( TEAM_IMC, null )
		other.Minimap_Hide( TEAM_MILITIA, null )
		other.SetTeam( TEAM_UNASSIGNED )
		other.SetOtherPanelHacked( true )
	}

	// the attackers win if the time runs out now, and their deaths no longer end the round
	FlagClear( "DefendersWinDraw" )
	ProtectTeamFromElimination( level.nv.attackingTeam )

	level.nv.HackedBigbrotherPanelIndex = GetPanelIndex( panel ) + 1
	level.nv.BigbrotherPanelHacked = true

	player.OnAttackerHacksPanel( level.nv.HackedBigbrotherPanelIndex )

	panel.SetBBPanelEstimatedHackingTime( BB_EXPLO_TIME )
	panel.SetBBPanelStartHackingTime( Time() )
	panel.SetBBPanelInProgress( true )

	file.hackedPlayer = player

	// the scoreboard counts a player's bombs planted as his assault score, his bombs defused as his defense score
	AddPlayerScore( player, "BombPlanted" )
	player.SetAssaultScore( player.GetAssaultScore() + 1 )

	foreach ( guy in GetPlayerArray() )
		Remote.CallFunction_Replay( guy, "SCB_BBAttackerHacks", player.GetEncodedEHandle() )

	// the site's turret changes sides with it, the other one shuts down
	local turret = GetBBTurretLinkedToPanel( panel )
	thread CaptureBBTurret( turret, level.nv.attackingTeam, player )

	foreach ( otherTurret in GetNPCArrayByClass( "npc_turret_mega_bb" ) )
	{
		if ( otherTurret != turret )
			ReleaseBBTurret( otherTurret )
	}

	thread ExplosionProgress( panel, BB_EXPLO_TIME )
}

// Makes the round's clock show val seconds left.
function JumpTimeLimit( val )
{
	local timeLimit = ( GetRoundTimeLimit_ForGameMode() * 60.0 ).tointeger()
	level.nv.roundStartTime = Time() - ( timeLimit - val )
	level.nv.roundEndTime = Time() + val
	level.nv.gameStateChangeTime = Time() - ( timeLimit - val )
}

function DefenderHacksPanel( panel, player )
{
	Assert( player.GetTeam() != level.nv.attackingTeam, "Player of team " + player.GetTeam() + " used panel when it was on his team!" )

	local defendingTeam = GetOtherTeam( level.nv.attackingTeam )
	panel.SetTeam( defendingTeam )

	foreach ( guy in GetPlayerArray() )
	{
		Remote.CallFunction_Replay( guy, "ServerCallback_BBPanelRefresh", panel.GetEncodedEHandle() )
		Remote.CallFunction_Replay( guy, "SCB_BBDefenderHacks", player.GetEncodedEHandle() )
	}

	panel.SetBBPanelEstimatedHackingTime( 0 )
	panel.SetBBPanelStartHackingTime( 0 )
	panel.SetBBPanelInProgress( false )

	// stops the bomb's countdown
	panel.Signal( "StopProgress" )

	ReleaseBBTurret( GetBBTurretLinkedToPanel( panel ) )

	player.OnDefenderHacksPanel()

	if ( !GamePlayingOrSuddenDeath() )
		return

	if ( GetTitanBuildRule() == eTitanBuildRule.RULE_POINT )
		AddTitanBuildPoint( player, "DefenderHacksPanel" )

	AddPlayerScore( player, "BombDefused" )
	player.SetDefenseScore( player.GetDefenseScore() + 1 )

	SetWinLossReasons( "#BIG_BROTHER_PANEL_HACKED", "#BIG_BROTHER_PANEL_HACKED" )
	SetWinner( defendingTeam )
}

// Where everyone watches a site's bomb go off from: the map's camera outside the site's building
function GetExplosionCam( panel )
{
	local cam = GetEnt( GetPanelIndex( panel ) == 0 ? "panel_cam10" : "panel_cam20" )
	return { origin = cam.GetOrigin(), angles = cam.GetAngles() }
}

function BBPanelHackStartFunc( panel, player )
{
	// the planter's team is told a bomb is being planted
	if ( player.GetTeam() != level.nv.attackingTeam )
		return

	foreach ( guy in GetPlayerArrayOfTeam( player.GetTeam() ) )
	{
		if ( guy != player )
			Remote.CallFunction_Replay( guy, "SCB_BBPanelHackingStart" )
	}
}

function BBPanelHackEndFunc( panel, player )
{
	// the hack is over, done or given up: the panel is open to the enemies of its team again
	// (the panel's own script left it usable by the hacker alone)
	if ( panel.GetTeam() != TEAM_UNASSIGNED && !level.nv.BigBrotherPanelExplosion )
	{
		panel.SetUsable()
		panel.SetUsableByGroup( "enemies pilot" )
		panel.Minimap_AlwaysShow( TEAM_IMC, null )
		panel.Minimap_AlwaysShow( TEAM_MILITIA, null )
	}

	if ( !IsValid( player ) || player.GetTeam() != level.nv.attackingTeam )
		return

	foreach ( guy in GetPlayerArrayOfTeam( level.nv.attackingTeam ) )
	{
		if ( guy != player )
			Remote.CallFunction_Replay( guy, "SCB_BBPanelHackingEnd" )
	}
}

function PanelHasGameModeKey( panel )
{
	if ( !panel.HasKey( "gamemode_bb" ) )
		return false

	return panel.kv.gamemode_bb == "1"
}

// 0 for Site A's panel, 1 for Site B's
function GetPanelIndex( panel )
{
	foreach ( index, name in file.bigBrotherPanelNames )
	{
		if ( name == panel.GetName() )
			return index
	}

	Assert( 0, "Panel " + panel.GetName() + " is not a bomb site" )
}

function OnBigBrotherPanelSpawn( panel )
{
	if ( !PanelHasGameModeKey( panel ) )
		return

	// a panel's name in the map is prop_bigbrother_panel_1 or prop_bigbrother_panel_2
	local targetname = panel.kv.targetname
	local panelIndex = targetname.slice( targetname.len() - 1 ).tointeger() - 1

	Assert( panelIndex >= 0 && panelIndex < file.bigBrotherPanelNames.len(), "Bomb site panel with the name " + targetname )

	panel.SetName( file.bigBrotherPanelNames[ panelIndex ] )

	panel.s.panelHackStartFunc 	= BBPanelHackStartFunc
	panel.s.panelHackEndFunc 	= BBPanelHackEndFunc
	panel.s.panelHackScope 		= this

	panel.s.leechTimeNormal = BB_PANEL_HACK_TIME
	panel.s.leechTimeFast = BB_PANEL_HACK_TIME_FAST

	local panelMats = GetHardpointMats( panelIndex )

	panel.Minimap_SetDefaultMaterial( GetMinimapMaterial( panelMats.neutral ) )
	panel.Minimap_SetFriendlyMaterial( GetMinimapMaterial( panelMats.friendly ) )
	panel.Minimap_SetEnemyMaterial( GetMinimapMaterial( panelMats.enemy ) )
	panel.Minimap_SetObjectScale( 0.11 )
	panel.Minimap_SetAlignUpright( true )
	panel.Minimap_SetClampToEdge( true )
	panel.Minimap_SetFriendlyHeightArrow( true )
	panel.Minimap_SetEnemyHeightArrow( true )
	panel.Minimap_SetZOrder( 10 )

	SetBBPanelUseSuccessFunc( panel, BigBrother_UseSuccessPanel, this )
	SetBBPanelUseFailFunc( panel, BigBrother_UseFailPanel, this )
	SetBBPanelUseStartFunc( panel, BigBrother_UseStartPanel, this )

	file.panels.append( panel )
}

function GetHardpointMats( panelIndex )
{
	local panelMaterials = [
		{ friendly = "hardpoint_friendly_a", neutral = "hardpoint_neutral_a", enemy = "hardpoint_enemy_a" },
		{ friendly = "hardpoint_friendly_b", neutral = "hardpoint_neutral_b", enemy = "hardpoint_enemy_b" },
	]

	return panelMaterials[ panelIndex ]
}

// The bomb's countdown, from the moment it is planted.
function ExplosionProgress( panel, waitTime )
{
	WaitSignalTimeout( panel, waitTime, "StopProgress" )

	// defused, or the round ended some other way and the next one took the panel back
	if ( panel.GetTeam() != level.nv.attackingTeam || !level.nv.BigbrotherPanelHacked )
		return

	if ( !GamePlayingOrSuddenDeath() )
		return

	// every defender is dead: the round is the attackers' already
	if ( IsTeamElimination( GetOtherTeam( level.nv.attackingTeam ) ) )
		return

	level.nv.BigBrotherPanelExplosion = true

	// nobody finishes a hack now
	panel.Signal( "StopHacking" )

	// everyone watches the explosion from outside
	local cam = GetExplosionCam( panel )
	foreach ( guy in GetPlayerArray() )
		Remote.CallFunction_Replay( guy, "SCB_BBExplosion", cam.origin.x, cam.origin.y, cam.origin.z, cam.angles.x, cam.angles.y, cam.angles.z )

	thread BombExplosion( panel )
}

function BombExplosion( panel )
{
	local panelEHandle = panel.GetEncodedEHandle()
	local players = GetPlayerArray()
	foreach ( player in players )
		Remote.CallFunction_Replay( player, "ServerCallback_BBPanelHud_Visible", panelEHandle, false )

	if ( players.len() )
		players[0].OnNuclearCoreExplosion()

	// the effect plays outside the site's building, where everyone is watching from
	local fxOrigin = GetEnt( GetPanelIndex( panel ) == 0 ? "out_A" : "out_B" ).GetOrigin()
	local origin = panel.GetOrigin()

	EmitSoundAtPosition( fxOrigin, "titan_nuclear_death_charge" )

	wait BB_EXPLO_CHARGE_TIME

	EmitSoundAtPosition( fxOrigin, "titan_nuclear_death_explode" )
	PlayFX( TITAN_NUCLEAR_CORE_FX_3P, fxOrigin, Vector( 0, RandomInt( 360 ), 0 ) )

	// twice, the second time for what the first one's dead left standing
	for ( local i = 0; i < 2; i++ )
	{
		RadiusDamage( origin,				// origin
			BB_EXPLO_DAMAGE_TITAN,			// titan damage
			BB_EXPLO_DAMAGE,				// pilot damage
			BB_EXPLO_RADIUS,				// radiusFalloffMax
			0,								// radiusFullDamage
			null,							// owner
			eDamageSourceId.bbpanel_explosion,
			false,							// alive only
			true,							// selfDamage
			null,							// team
			null,							// scriptFlags
			true )							// through walls

		wait 1.7
	}

	wait 1.0

	// the defenders may all have died just before the bomb went off, which ended the round on its own
	if ( GamePlayingOrSuddenDeath() )
	{
		SetWinLossReasons( "#BIG_BROTHER_ENEMY_PANEL_DESTROYED", "#BIG_BROTHER_FRIENDLY_PANEL_DESTROYED" )
		SetWinner( level.nv.attackingTeam )
	}
}
