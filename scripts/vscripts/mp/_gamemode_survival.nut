// Survival, from Titanfall Online. Teams of survivors (TEAM_SURVIVAL0 and up, survival_team_size players each: two in the
// survival playlist, three in survival_trios) fight each other and the Spectre team (TEAM_SPECTRE): AI Spectres, AI Titans and
// the players of every team that was wiped out. A survivor team shares its respawn tokens: a survivor who dies while his team
// has one spends it and respawns right after the kill replay. Without one he sits out the respawn timer (Survival_GetRespawnDelay)
// as long as a teammate is alive, and the team joins the Spectre team once all of them are dead at the same time. Kills
// give the team XP, team levels give max health, health regen and a skill point,
// and skill points buy the skills of _survival_skill_tree.nut. Loot on the ground (mp/_gamemode_survival_item) gives weapons,
// their sights and mods, and respawn tokens, until the closing ring is the last circle.
// An evac dropship (mp/_evac_survival) ends the match: the survivors on board win, or the Spectre team if nobody gets away.

level.playerTeam	<- {}		// entity index -> team the player last spawned on
level.wallrun 		<- {}		// player index -> wall run unlocked
level.doublejump	<- {}		// player index -> double jump unlocked
level.hacking 		<- {}		// player index -> hacking unlocked
level.PlayerDatas	<- {}		// player index -> skill points, learned skills and what they give, see InitPlayerDatas
level.TeamLevelPoint <- [6, 8, 8, 10, 10, 12, 12, 16, 16, 20, 20, 99999]	// team XP needed to leave each team level
level.SkillTreeTable <- GetSurvivalSkillTree()
level.SpectreModel <- IMC_SPECTRE_MODEL		// model of the Spectre team's AI Spectres, read by mp/_ai_soldiers
level.SpectreAddedHP <- 0
level.AutoTechOrder <- {}		// tactical ability -> the order auto-spend learns the skills in
level.AutoTechOrder["mp_ability_cloak"] 	<- [5, 11, 6, 8, 9, 10, 23, 12, 7, 13, 24, 25, 20, 21, 26]
level.AutoTechOrder["mp_ability_sonar"] 	<- [5, 14, 6, 8, 9, 23, 10, 15, 7, 16, 24, 25, 26, 20, 21]
level.AutoTechOrder["mp_ability_heal"] 		<- [5, 17, 6, 8, 9, 10, 23, 18, 7, 19, 24, 25, 20, 21, 26]
level.TeleportTarget <- null				// the Spectre player that mp_ability_teleport jumps to

const SURVIVAL_TEAM_SIZE_DEFAULT = 2				// players per survivor team without the playlist var survival_team_size
const SURVIVAL_TEAM_SIZE_MAX = 3					// the HUD lists two teammates (cl_gamemode_survival_hud.nut)
const SURVIVAL_PILOT_HP_MAX = 400
const SURVIVAL_SPECTRE_HP_MAX = 150
const SURVIVAL_SPECTRE_UPGRADE_TIME = 360
const SURVIVAL_AI_RESPAWN_DELAY = 30
const SURVIVAL_AI_COUNT = 64						// the AI Spectres of a match, at the least (Titanfall Online had 32)
const SURVIVAL_AI_PER_TEAM = 8						// with more survivor teams in the match than that is for: two drop pods of Spectres for each
const SURVIVAL_AI_COUNT_MAX = 120					// and no more than a server has been tried with (thirty teams' worth, on Kings Canyon)
const SURVIVAL_AI_SQUAD_MEMBERS = 11				// the Spectres are in squads of about this many: six for the 64, each dropping at its own point

const SURVIVAL_POINT_SPECTRE = 1
const SURVIVAL_POINT_PLAYER = 5
const SURVIVAL_POINT_TITAN = 5

const SURVIVAL_SKILL_POINT_PLAYER = 0				// skill points for killing a player
const SURVIVAL_SKILL_POINT_LEVEL_UP = 1				// skill points for a team level
const SURVIVAL_SKILL_POINT_INIT = 0					// skill points at the start

const SURVIVAL_RESPAWN_TOKENS_PER_PLAYER = 1		// a survivor team starts with this many respawn tokens for each player it has room for
const SURVIVAL_RESPAWN_DELAY_DEFAULT = 30			// the respawn timer of a playlist without riff_respawn_delay (private_match)
const SURVIVAL_RESPAWN_WAIT_FOREVER = 99999			// a player of the last team to die does not respawn

const SURVIVAL_HEALTH_REGEN = 2						// health regen rate of a team at level 0

const SURVIVAL_WEAPON_DISAPPEAR_TIME = 60			// seconds until a dropped weapon is removed

const SURVIVAL_TELEPORT_UPDATE_PERIOD = 20			// seconds between two updates of level.TeleportTarget

const SURVIVAL_MOVE_SPEED_BASE = -0.2				// a survivor's move speed scale without skills: 80%. Move Speed 2 gives 100%.

// The Radar tech type's Minion Detector: the AI within this distance (2D) of the survivor are on his minimap, not the whole
// map's as with the Pilot Kit. About a sixth of Kings Canyon's width (65000 units); a stock map is about this wide in all.
const SURVIVAL_MINION_DETECTOR_RADIUS = 11000
const SURVIVAL_MINION_DETECTOR_PERIOD = 0.5

const SURVIVAL_START_POINT_HOLD_TIME = 10.0			// seconds a start point stays kept for the player it was given to

const SURVIVAL_PLAYER_TITAN_HULL_SCALE = 0.5		// a player's Titan has this much of its usual hull health

// The player settings of a player on the Spectre team: a Spectre's body and first person arms, as the Spectre Camo burn card
const SURVIVAL_SPECTRE_PLAYER_SETTINGS = "pilot_spectre"

// The tactical ability a survivor picks at the start. Also the skill code minus one of that pick.
enum eTechType
{
	Assassin,		// mp_ability_cloak
	Engineer,		// mp_ability_sonar
	SuperHuman		// mp_ability_heal
}

function main()
{
	IncludeScript( "mp/_gamemode_survival_item", this )
	IncludeScript( "mp/_gamemode_survival_ai_titan", this )
	IncludeScript( "mp/_gamemode_survival_droppod", this )

	PrecacheModel( IMC_SPECTRE_MODEL )
	PrecacheModel( MILITIA_SPECTRE_MODEL )
	SurvivalItem_Precache()

	AddCallback_PlayerOrNPCKilled( Survival_OnPlayerOrNPCKilled )
	AddCallback_OnPlayerKilled( PlayerOnDeath )
	AddCallback_OnPlayerRespawned( PlayerOnRespawn )
	AddCallback_GameStateEnter( eGameState.Playing, SpawnAITitan )
	AddCallback_GameStateEnter( eGameState.Prematch, Survival_SetupRing )
	AddCallback_GameStateEnter( eGameState.Playing, Survival_StartRing )
	AddCallback_GameStateEnter( eGameState.WinnerDetermined, SurvivalRing_Clear )
	AddCallback_OnClientConnected( OnPlayerConnected )
	AddCallback_OnClientDisconnected( OnPlayerDisconnected )
	SetCallback_OnTryGameModeAnnouncement( TrySurvivalModeAnnouncement )
	SetCallback_OnCheckGameResult( CheckGameResult )
	SetCallback_OnCustomPilotPreset( CustomPilotPreset )
	SetCallback_OnChangeLoadout( ChangeLoadout )

	AddSpawnCallback( "npc_spectre", OnSpawnSpectre )
	AddSpawnCallback( "npc_titan", Survival_OnTitanSpawned )
	AddCallback_OnTitanBecomesPilot( Survival_OnTitanBecomesPilot )
	AddCallback_OnPilotBecomesTitan( Survival_OnPilotBecomesTitan )
	SetCallback_TitanBuildRuleFunc( eTitanBuildRule.RULE_TIME, eTitanBuildEvent.START, OnStartTitanBuildProgress )

	AddClientCommandCallback( "SurvivalSkillMenu", ClientCommand_SurvivalSkillMenu )
	AddClientCommandCallback( "SelectTechtree", ClientCommand_SelectTechtree )
	AddClientCommandCallback( "UnLockSkill", ClientCommand_UnLockSkill )

	// Cheat mode for testing: 100 skill points, wall run and double jump, a fast evac, an evac dropship that takes no damage.
	// Never leave it on.
	level.survivalCheatOn <- false

	// set once the first survivor team is wiped out (PlayerOnDeath), read by Survival_PickTeam
	level.survivalTeamWipedOut <- false

	// UID -> Time() before which a survivor who left while sitting out the respawn timer does not respawn, should he come back
	level.survivalRespawnTimeOfLeavers <- {}

	local maxPlayers = GetCurrentPlaylistVarInt( "max_players", 16 )

	for ( local i = 0; i <= maxPlayers; i++ )
		level.playerTeam[i] <- TEAM_INVALID

	// Read once, for the whole match: the size of the survivor teams, and the last survivor team players are put on. The teams
	// used are as many as max_players needs, at most TEAM_SURVIVAL0 to TEAM_SURVIVAL_LAST (26 teams).
	level.survivalTeamSize <- max( 1, min( GetCurrentPlaylistVarInt( "survival_team_size", SURVIVAL_TEAM_SIZE_DEFAULT ), SURVIVAL_TEAM_SIZE_MAX ) )
	local teamsNeeded = ( maxPlayers + level.survivalTeamSize - 1 ) / level.survivalTeamSize
	level.survivalLastTeam <- min( TEAM_SURVIVAL0 + max( 1, teamsNeeded ) - 1, TEAM_SURVIVAL_LAST )

	// the team levels and respawn tokens, which start from the team size
	InitTeamData()

	// no AI for the IMC and the Militia
	Disable_MILITIA()
	Disable_IMC()

	// only the Spectre team gets AI Spectres
	FlagClear( "Disable_SPECTRE" )

	level.npcRespawnWait = SURVIVAL_AI_RESPAWN_DELAY
	level.EnableAIWeaponDrop = false

	// bots spawn as Pilots: a Titan is a skill in this mode
	FlagSet( "PilotBot" )

	// used by the scripts of the Spectre players' abilities (weapons/mp_ability_transfer, weapons/mp_ability_teleport)
	Globalize( SetMoveSpeedScaleAdd )
	Globalize( GiveSpectreMainWeapons )

	// mp/spawn.nut FindStartSpawnPoint, on a map that lists its points of interest
	Globalize( Survival_FindStartSpawnPoint )
	level.survivalStartPOIs <- {}				// team -> { poi, anchor }: where Survival_FindStartSpawnPoint starts the team
	level.survivalStartPointsTaken <- {}		// spawn point -> Time() it was given to a starting player

	// the teams start in drop pods (mp/_gamemode_survival_droppod.nut); after OnPlayerConnected, which puts a player on his team
	SurvivalDropPod_Init()

	thread StartSurvival()
}

// Titanfall Online called SetupTeamDeathmatchNPCs() from main() without a thread. That function waits until the AI squads
// start to spawn, a few seconds before the match begins, so everything after it ran at that moment: the timers below count
// from there, and mp/_evac (SurvivalShouldRunEvac) is loaded by then.
function StartSurvival()
{
	SetupTeamDeathmatchNPCs()

	level.max_npc_per_side = SURVIVAL_AI_COUNT_MAX	// SetGameModeAICount() and SetLevelAICount() take no more than this
	thread UpdateAICount()

	UpdateItemSpawn()

	thread UpgradeSpectre()
	thread UpdateTeleportTarget()
	thread UpdateTitanTimes()

	Weapon_SetDespawnTime( SURVIVAL_WEAPON_DISAPPEAR_TIME )

	if ( level.survivalCheatOn )
		thread SurvivalShouldRunEvac( 5, 100, 3 )
	else if ( level.pointsOfInterest )
		thread SurvivalShouldRunEvac( null, 0, 1 )	// the closing ring: the evac when a single team is left, at its center
	else
		thread SurvivalShouldRunEvac( 60*10, 60*3 + 10, 2 )
}

// The closing ring (mp/_survival_ring.nut), on a map that lists its points of interest. It is set up once, as the match
// leaves the waiting for players and before the teams get their starts, sized for the survivor teams then: the ones with
// players, and no fewer than the players the server knows of fill, with the ones who are still loading the map.
function Survival_SetupRing()
{
	if ( !level.pointsOfInterest || level.survivalRingStartPOIs != null )
		return

	local knownPlayers = GetConnectingAndConnectedPlayerArray().len() + GetPendingClientsCount()
	local knownTeams = ( knownPlayers + level.survivalTeamSize - 1 ) / level.survivalTeamSize
	SurvivalRing_Setup( level.pointsOfInterest, max( Survival_GetTeamCount(), knownTeams ) )
}

function Survival_StartRing()
{
	if ( !level.pointsOfInterest )
		return

	Survival_SetupRing()
	SurvivalRing_Start()
}

function IsSurvivalTeam( team )
{
	return team >= TEAM_SURVIVAL0 && team < TEAM_COUNT
}

// The survivor teams in the match. A team counts while it has a player on it, as the HUD counts it: an eliminated
// survivor is moved to the Spectre team.
function Survival_GetTeamCount()
{
	local teams = {}
	foreach ( player in GetPlayerArray() )
	{
		if ( IsSurvivalTeam( player.GetTeam() ) )
			teams[ player.GetTeam() ] <- true
	}

	return teams.len()
}

// The AI Spectres of the Spectre team are as many as the survivor teams in the match call for: SURVIVAL_AI_PER_TEAM for
// each, and no fewer than Titanfall Online's SURVIVAL_AI_COUNT, which is what a match of up to eight teams has. As teams
// are eliminated the Spectres that fall are not replaced until they are that few again. (The AI Titans:
// mp/_gamemode_survival_ai_titan.nut.)
function UpdateAICount()
{
	for ( ;; )
	{
		local count = max( SURVIVAL_AI_COUNT, min( Survival_GetTeamCount() * SURVIVAL_AI_PER_TEAM, SURVIVAL_AI_COUNT_MAX ) )
		if ( count != level.gameModeAICount[ TEAM_SPECTRE ] || count != level.levelAICount[ TEAM_SPECTRE ] )
		{
			SetGameModeAICount( count, TEAM_SPECTRE )
			SetLevelAICount( count, TEAM_SPECTRE )
			level.aiSquadCount = ( count + SURVIVAL_AI_SQUAD_MEMBERS - 1 ) / SURVIVAL_AI_SQUAD_MEMBERS
			printt( "Survival: " + count + " AI Spectres in " + level.aiSquadCount + " squads for " + Survival_GetTeamCount() + " survivor teams" )
		}

		wait 5.0
	}
}

// Called by FindStartSpawnPoint() for a survivor's Pilot on a map that lists its points of interest (level.pointsOfInterest,
// mp/spawn.nut SetupPointsOfInterest). Each team starts at a point of interest of its own (Survival_AssignStartPOI), on the
// free Pilot spawn points of it nearest to the team's anchor and nearer to it than to the anchor of another team there.
// When they are all taken the player spawns as on a respawn.
function Survival_FindStartSpawnPoint( player, spawnDataIndex )
{
	local team = player.GetTeam()
	if ( !IsSurvivalTeam( team ) )
		return FindSpawnPoint( player, false, spawnDataIndex )

	if ( !( team in level.survivalStartPOIs ) && !Survival_AssignStartPOI( team ) )
		return FindSpawnPoint( player, false, spawnDataIndex )

	local start = level.survivalStartPOIs[ team ]
	local otherAnchors = []
	foreach ( otherTeam, other in level.survivalStartPOIs )
	{
		if ( otherTeam != team && other.poi == start.poi )
			otherAnchors.append( other.anchor )
	}

	// before the match nobody has moved yet, so a point in sight of another team's start is as good as any
	local ignoreVisible = GetGameState() <= eGameState.Prematch
	local time = Time()

	foreach ( spawnpoint in ArrayClosest( Survival_GetPOISpawnpoints( start.poi ), start.anchor ) )
	{
		local origin = spawnpoint.GetOrigin()
		local ownDistSqr = DistanceSqr( origin, start.anchor )
		local nearerToOther = false
		foreach ( anchor in otherAnchors )
		{
			if ( DistanceSqr( origin, anchor ) < ownDistSqr )
			{
				nearerToOther = true
				break
			}
		}
		if ( nearerToOther )
			continue

		if ( spawnpoint in level.survivalStartPointsTaken && time - level.survivalStartPointsTaken[ spawnpoint ] < SURVIVAL_START_POINT_HOLD_TIME )
			continue

		if ( !IsSpawnpointValid( spawnpoint, team, ignoreVisible, player ) )
			continue

		level.survivalStartPointsTaken[ spawnpoint ] <- time
		spawnpoint.s.lastUsedTime = time
		player.SetLastSpawnPoint( spawnpoint )
		return spawnpoint
	}

	return FindSpawnPoint( player, false, spawnDataIndex )
}

// A random point of interest inside the ring as it starts for the team, among the ones with the fewest teams for their size:
// every point of interest gets a team first, then the ones that take two (startTeams: Kings Canyon's biggest) their second,
// and only once all of them are full a point of interest takes a team more, the ones with the fewest teams first. The team's
// anchor is the Pilot spawn point of the point of interest nearest its center for the first team there, the one farthest
// from the other teams' anchors for the next ones. False when no point of interest has Pilot spawn points.
function Survival_AssignStartPOI( team )
{
	Survival_SetupRing()

	local teamCounts = {}
	foreach ( start in level.survivalStartPOIs )
		teamCounts[ start.poi ] <- ( start.poi in teamCounts ? teamCounts[ start.poi ] : 0 ) + 1

	local bestKey = null
	local bestPOIs = []
	foreach ( poi in level.survivalRingStartPOIs )
	{
		if ( !Survival_GetPOISpawnpoints( poi ).len() )
			continue

		local count = poi in teamCounts ? teamCounts[ poi ] : 0
		local overflow = count < poi.startTeams ? 0 : count - poi.startTeams + 1
		local key = overflow * 1000 + count
		if ( bestKey == null || key < bestKey )
		{
			bestKey = key
			bestPOIs = []
		}
		if ( key == bestKey )
			bestPOIs.append( poi )
	}
	if ( !bestPOIs.len() )
		return false

	local poi = Random( bestPOIs )
	local otherAnchors = []
	foreach ( start in level.survivalStartPOIs )
	{
		if ( start.poi == poi )
			otherAnchors.append( start.anchor )
	}

	local anchor = null
	local bestScore = null
	foreach ( spawnpoint in Survival_GetPOISpawnpoints( poi ) )
	{
		local origin = spawnpoint.GetOrigin()
		local score
		if ( otherAnchors.len() )
		{
			// the distance to the nearest other anchor, the greater the better
			score = null
			foreach ( otherAnchor in otherAnchors )
			{
				local distSqr = DistanceSqr( origin, otherAnchor )
				if ( score == null || distSqr < score )
					score = distSqr
			}
			score = -score
		}
		else
		{
			score = Distance2DSqr( origin, poi.center )
		}

		if ( bestScore == null || score < bestScore )
		{
			bestScore = score
			anchor = origin
		}
	}

	level.survivalStartPOIs[ team ] <- { poi = poi, anchor = anchor }
	printt( "Survival: team " + team + " starts at the point of interest at " + poi.center + " (" + ( otherAnchors.len() + 1 ) + " of " + poi.startTeams + " teams it takes first)" )
	return true
}

// the Pilot spawn points within the point of interest's radius (2D), found once
function Survival_GetPOISpawnpoints( poi )
{
	if ( !( "pilotSpawnpoints" in poi ) )
	{
		poi.pilotSpawnpoints <- []
		foreach ( spawnpoint in SpawnPoints_GetPilot() )
		{
			if ( Distance2D( spawnpoint.GetOrigin(), poi.center ) <= poi.radius )
				poi.pilotSpawnpoints.append( spawnpoint )
		}
	}
	return poi.pilotSpawnpoints
}

// Skills change the body of a living Pilot at once. A dead player or a Titan gets them at the next spawn (ApplySkillsOnRespawn).
function IsAlivePilot( player )
{
	return IsAlive( player ) && !player.IsTitan()
}

// Titanfall Online's player.SetMoveSpeedScaleAdd( SpeedScale ): the move speed scale of the player is 1.0 + SpeedScale
// (-0.35: 65% speed). CBasePlayer::UpdateMoveSpeedScale adds it to the scale of a Pilot, so it stays when stim starts
// or ends and when the player leaves a Titan. A Titan is not slowed.
function SetMoveSpeedScaleAdd( player, SpeedScale )
{
	player.s.moveSpeedScaleAdd <- SpeedScale
	player.UpdateMoveSpeedScale()
}

// Titanfall Online's player.GetPrimaryWeapon(): the main weapon that is neither a sidearm nor an anti-titan weapon
function GetPrimaryWeapon( player )
{
	foreach ( weapon in player.GetMainWeapons() )
	{
		if ( weapon.GetWeaponInfoFileKeyField( "is_sidearm" ) == 1 )
			continue

		if ( weapon.GetWeaponInfoFileKeyField( "is_anti_titan" ) == 1 )
			continue

		return weapon
	}

	return null
}

function LevelCheck( player, curLevel, bRespawn )
{
	if ( IsValid( player ) == false )
		return

	// the Spectre team has no levels
	local ThisTeam = player.GetTeam()
	if ( ThisTeam == TEAM_SPECTRE )
		return

	// Max health: +50 every odd level, up to +300. Health regen: +1 at levels 5, 8 and 11. (Titanfall Online added the +1 on
	// every call, so each respawn and each team member raised the regen of the team again.)
	local TeamLevel = level.TeamLevel[ThisTeam]
	switch ( curLevel )
	{
		case 0:
		{
			SetMoveSpeedScaleAdd( player, SURVIVAL_MOVE_SPEED_BASE )
			break
		}
		case 1:
		case 2:
		{
			TeamLevel.MaxHP = SURVIVAL_PILOT_HP_MAX + 50
			break
		}
		case 3:
		case 4:
		{
			TeamLevel.MaxHP = SURVIVAL_PILOT_HP_MAX + 100
			break
		}
		case 5:
		case 6:
		{
			TeamLevel.MaxHP = SURVIVAL_PILOT_HP_MAX + 150
			TeamLevel.HealthRegen = SURVIVAL_HEALTH_REGEN + 1
			break
		}
		case 7:
		{
			TeamLevel.MaxHP = SURVIVAL_PILOT_HP_MAX + 200
			TeamLevel.HealthRegen = SURVIVAL_HEALTH_REGEN + 1
			break
		}
		case 8:
		{
			TeamLevel.MaxHP = SURVIVAL_PILOT_HP_MAX + 200
			TeamLevel.HealthRegen = SURVIVAL_HEALTH_REGEN + 2
			break
		}
		case 9:
		case 10:
		{
			TeamLevel.MaxHP = SURVIVAL_PILOT_HP_MAX + 250
			TeamLevel.HealthRegen = SURVIVAL_HEALTH_REGEN + 2
			break
		}
		case 11:
		case 12:
		{
			TeamLevel.MaxHP = SURVIVAL_PILOT_HP_MAX + 300
			TeamLevel.HealthRegen = SURVIVAL_HEALTH_REGEN + 3
			break
		}
	}

	if ( !bRespawn )
		Remote.CallFunction_NonReplay( player, "ServerCallback_Announcement", GetStringID( "#SURVIVAL_LEVEL_UP" ), 0 )

	UpdateMaxHP( player )
}

// Every survivor starts with a pistol only. ApplySkillsOnRespawn gives the primary weapon, the ordnance and the tactical
// ability of the learned skills, with their mods. (Titanfall Online ran this once, when the player connected and had none.)
function CustomPilotPreset( player, loadout )
{
	print_digm( player.GetPlayerName() + " Team = " + player.GetTeam() + " loadout = " + loadout )
	loadout.primary = null
	loadout.primaryMods = []
	loadout.primaryAttachment = null
	loadout.secondary = SURVIVAL_SPAWN_PISTOL
	loadout.secondaryMods = clone level.survivalPistolMods
	loadout.sidearm = null
	loadout.sidearmMods = []
	loadout.ordnance = null
	loadout.ordnanceMods = []
	loadout.tactical <- null
	loadout.tacticalMods <- []

	InitPlayerDatas( player )
}

function ChangeLoadout( player )
{
	print_digm( player.GetPlayerName() + " Team = " + player.GetTeam() )
	if ( !( player.GetPlayerIndex() in level.wallrun ) )
	{
		// nobody can wall run, double jump or hack before learning the skill
		level.wallrun[player.GetPlayerIndex()] <- false
		level.doublejump[player.GetPlayerIndex()] <- false
		level.hacking[player.GetPlayerIndex()] <- false
		player.SetWallRun( false )
		player.SetDoubleJump( false )
		player.SetHacking( false )
	}

	if ( player.GetTeam() != TEAM_SPECTRE )
	{
		player.SetWallRun( level.wallrun[player.GetPlayerIndex()] )
		player.SetDoubleJump( level.doublejump[player.GetPlayerIndex()] )
		player.SetHacking( level.hacking[player.GetPlayerIndex()] )
	}
}

// The weapons and abilities of a player on the Spectre team
function GiveSpectreWeapons( player )
{
	TakeAllWeapons( player )

	player.GiveOffhandWeapon( "mp_ability_transfer", 0 )
	player.GiveOffhandWeapon( "mp_ability_teleport", 1 )

	GiveSpectreMainWeapons( player )
}

// A Spectre player's guns, full: at the spawn, and again when Transfer takes him into another Spectre. The old ones go at
// once (TakeWeapon would only remove them after the new ones failed to be given).
function GiveSpectreMainWeapons( player )
{
	foreach ( weapon in player.GetMainWeapons() )
		player.TakeWeapon_NoDelete( weapon.GetClassname() ).Destroy()

	local launcher = player.GiveWeapon( "mp_weapon_rocket_launcher" )
	local weapon = player.GiveWeapon( "mp_weapon_car" )

	launcher.SetWeaponPrimaryAmmoCount( 5 )
	weapon.SetWeaponPrimaryAmmoCount( 120 )

	player.SetActiveWeapon( "mp_weapon_car" )
}

function PlayerOnRespawn( player )
{
	InitPlayerDatas( player )

	level.PlayerDatas[player.GetPlayerIndex()].RespawnPending = false
	Survival_SetRespawnTime( player, 0 )

	if ( IsPilot( player ) )
	{
		local ThisTeam = player.GetTeam()

		if ( ThisTeam == TEAM_SPECTRE )
		{
			// A player on the Spectre team is a Spectre. Titanfall Online set the first person arms on the client
			// (player.SetViewModelName); here the Spectre player settings give them, as for the Spectre Camo burn card.
			SetPlayerSetFile( player, SURVIVAL_SPECTRE_PLAYER_SETTINGS )

			if ( player.IsWallRun() )
				player.SetWallRun( false )

			if ( !player.IsDoubleJump() )
				player.SetDoubleJump( true )

			GiveSpectreWeapons( player )

			player.SetModel( IMC_SPECTRE_MODEL )
			player.SetWeaponDrop( true )

			SetMoveSpeedScaleAdd( player, -0.2 )

			player.SetMaxHealth( SURVIVAL_SPECTRE_HP_MAX )
			player.SetHealth( SURVIVAL_SPECTRE_HP_MAX )
		}
		else if ( IsSurvivalTeam( ThisTeam ) )
		{
			local weaponsArray = player.GetMainWeapons()
			foreach ( weapon in weaponsArray )
			{
				weapon.SetWeaponPrimaryAmmoCount( 24000 )
				weapon.SetWeaponPrimaryClipCount( 12 )
			}

			// the loadout has no primary weapon, so nothing made the pistol the active weapon
			if ( weaponsArray.len() > 0 && !IsValid( player.GetActiveWeapon() ) )
				player.SetActiveWeapon( weaponsArray[0].GetClassname() )

			// A bot has no skill menu: it gets a random tech type and spends its points by itself
			local PlayerData = level.PlayerDatas[player.GetPlayerIndex()]
			if ( player.IsBot() && PlayerData.tactical == null )
				SelectTechtree( player, RandomInt( 0, 3 ), true )

			LevelCheck( player, level.TeamLevel[ThisTeam].Lv, true )
			ApplySkillsOnRespawn( player )

			if ( player.s.respawnCount == 1 )
				SendTeamPoint( player )

			// Titanfall Online opened its tech type picker from code. The menu opens by itself once, at the first spawn.
			if ( !player.IsBot() && PlayerData.tactical == null && !PlayerData.SkillMenuOpened )
			{
				PlayerData.SkillMenuOpened = true
				thread OpenSkillMenuOutOfDropPod( player )
			}

			SendRespawnTokens( player )

			if ( level.survivalCheatOn )
			{
				if ( !player.IsWallRun() )
					player.SetWallRun( true )

				if ( !player.IsDoubleJump() )
					player.SetDoubleJump( true )
			}
		}

		local PlayerIndex = player.GetPlayerIndex()
		if ( level.PlayerDatas[PlayerIndex].IsEnableTitanBuild )
		{
			player.SetTitanRespawnTime( Time() + player.GetTitanBuildTime() )
			if ( player.IsTitanReady() )
			{
				print_digm( "Player TitanReady Init, Time = " + Time() + " GetTitanBuildTime = " + player.GetTitanBuildTime() )
				player.SetTitanBuildStarted( false )
				player.SetTitanReady( false )
				StartTitanBuildProgress( player )
			}
		}
	}

	print_digm( player.GetPlayerName() + " Team = " + player.GetTeam() + " HP = " + player.GetHealth() + " MaxHP = " + player.GetMaxHealth() )
	print_digm( " IsTitanBuildStarted = " + player.IsTitanBuildStarted() + " IsTitanReady = " + player.IsTitanReady() + " TitanRespawnTime = " + player.GetTitanRespawnTime() )
}

// The first spawn is in the team's drop pod (mp/_gamemode_survival_droppod.nut): the menu opens once he is out of it
function OpenSkillMenuOutOfDropPod( player )
{
	player.EndSignal( "Disconnected" )

	if ( IsPlayerInCinematic( player ) )
		player.WaitSignal( "PlayerCinematicDone" )

	Remote.CallFunction_UI( player, "ServerCallback_SurvivalOpenSkillMenu", 0 )
}

// true while a player can still play as a survivor: he is alive on a survivor team, or dead on one and due to respawn (a
// respawn token he spent, or the respawn timer while a teammate is alive)
function IsSurvivor()
{
	foreach ( player in GetPlayerArray() )
	{
		if ( !IsSurvivalTeam( player.GetTeam() ) )
			continue

		if ( IsAlive( player ) )
			return true

		local PlayerIndex = player.GetPlayerIndex()
		if ( PlayerIndex in level.PlayerDatas && level.PlayerDatas[PlayerIndex].RespawnPending )
			return true
	}

	return false
}

// Replaces the time limit check of the Playing state (SetCallback_OnCheckGameResult). level.nv.winningTeam is a bitmask of
// the winning teams in this mode.
function CheckGameResult()
{
	local timeLimit = ( GetTimeLimit_ForGameMode() * 60.0 ).tointeger()

	if ( GameTime.TimeSpentInCurrentState() > timeLimit )
	{
		// A map with the closing ring has an epilogue: the evac dropship comes to the ring's center for every team still
		// alive, and it decides the match (SetEvacGameResult). Without an evac point the living teams win now.
		if ( level.pointsOfInterest && IsSurvivor() && Survival_RunEpilogueEvac() )
			return false

		// every team with a living survivor wins
		level.nv.winningTeam = 0
		local playerArray = GetPlayerArray()

		foreach ( player in playerArray )
		{
			if ( IsAlive( player ) == false )
				continue

			if ( player.GetTeam() == TEAM_SPECTRE )
				continue

			level.nv.winningTeam = level.nv.winningTeam | ( 1 << player.GetTeam() )
		}

		if ( level.nv.winningTeam == 0 )
			level.nv.winningTeam = ( 1 << TEAM_SPECTRE )

		SetWinLossReasons( "#GAMEMODE_TIME_LIMIT_REACHED", "#GAMEMODE_TIME_LIMIT_REACHED" )
		SetGameState( eGameState.WinnerDetermined )
		return true
	}
	else
	{
		if ( !IsSurvivor() )
		{
			print_digm( "Survivor Not Found!!!" )

			// (Titanfall Online gave the time limit as the reason here too)
			SetWinLossReasons( "#GAMEMODE_ENEMY_PILOTS_ELIMINATED", "#GAMEMODE_FRIENDLY_PILOTS_ELIMINATED" )

			level.nv.winningTeam = ( 1 << TEAM_SPECTRE )
			SetGameState( eGameState.WinnerDetermined )
			return true
		}
	}

	return false
}

// Runs at every respawn (SetCallback_OnTryGameModeAnnouncement)
function TrySurvivalModeAnnouncement( player )
{
	local EntIndex = player.GetEntIndex()
	local LastTeam = ( EntIndex in level.playerTeam ) ? level.playerTeam[EntIndex] : TEAM_INVALID
	level.playerTeam[EntIndex] <- player.GetTeam()

	if ( player.GetTeam() == TEAM_SPECTRE && LastTeam != TEAM_SPECTRE )
	{
		// first spawn on the Spectre team, after the whole team died
		Remote.CallFunction_NonReplay( player, "ServerCallback_SurvivalBecameSpectre" )
	}
	else if ( !player.s.hasDoneTryGameModeAnnouncement )
	{
		// the game mode announcement of the first spawn, once the drop pod is down (it waits for the cinematic intro, and
		// this callback runs in a thread that cannot wait)
		thread TryGameModeAnnouncement( player )
	}
}

function WaitRespawnForever( player )
{
	level.PlayerDatas[player.GetPlayerIndex()].RespawnPending = false
	Survival_SetRespawnTime( player, 0 )
	player.s.postDeathThreadStartTime = Time() + SURVIVAL_RESPAWN_WAIT_FOREVER
	player.s.respawnNotBeforeTime = Time() + SURVIVAL_RESPAWN_WAIT_FOREVER
}

// Seconds a survivor without a respawn token sits out: the playlist's riff_respawn_delay, SURVIVAL_RESPAWN_DELAY_DEFAULT
// on a playlist that does not set it. (The base game's own check of riff_respawn_delay in PlayerShouldObserve is a no-op
// there, which let everyone respawn at once.)
function Survival_GetRespawnDelay()
{
	return GetCurrentPlaylistVarInt( "riff_respawn_delay", SURVIVAL_RESPAWN_DELAY_DEFAULT )
}

// The player respawns right after the kill replay: past the base game's riff_respawn_delay, and past Survival's own timer
function Survival_RespawnAfterKillReplay( player )
{
	player.s.postDeathThreadStartTime = Time() - GetCurrentPlaylistVarInt( "riff_respawn_delay", 0 )
	player.s.respawnNotBeforeTime = 0
	Survival_SetRespawnTime( player, 0 )
}

// The Time() the dead player respawns when the respawn timer is up, 0 while he does not sit it out. His HUD and his
// teammates' show it (player.nv.survivalRespawnTime, client/cl_gamemode_survival_hud.nut).
function Survival_SetRespawnTime( player, respawnTime )
{
	if ( player.nv.survivalRespawnTime != respawnTime )
		player.nv.survivalRespawnTime = respawnTime
}

// True for a dead survivor who spent a respawn token and respawns after his kill replay
function Survival_IsRespawningWithToken( player )
{
	local PlayerIndex = player.GetPlayerIndex()
	return !IsAlive( player ) && PlayerIndex in level.PlayerDatas && level.PlayerDatas[PlayerIndex].RespawnPending && player.nv.survivalRespawnTime == 0
}

// The dead survivor spends a respawn token of his team and respawns right after the kill replay
function Survival_SpendRespawnToken( player )
{
	local team = player.GetTeam()
	level.survivalRespawnTokens[team]--
	level.PlayerDatas[player.GetPlayerIndex()].RespawnPending = true
	Survival_RespawnAfterKillReplay( player )
	SendTeamRespawnTokens( team )
	printt( "Survival: " + player.GetPlayerName() + " spent a respawn token, " + level.survivalRespawnTokens[team] + " left for team " + team )
}

// The dead survivor sits out the respawn timer
function Survival_StartRespawnTimer( player )
{
	local respawnTime = Time() + Survival_GetRespawnDelay()
	level.PlayerDatas[player.GetPlayerIndex()].RespawnPending = true
	player.s.postDeathThreadStartTime = Time() - GetCurrentPlaylistVarInt( "riff_respawn_delay", 0 )
	player.s.respawnNotBeforeTime = respawnTime
	Survival_SetRespawnTime( player, respawnTime )
}

// A respawn token for the team spends itself at once on a dead teammate who sits out the respawn timer, the one who has the
// longest left first; the team keeps it otherwise
function Survival_SpendTokensOnWaitingPlayers( team )
{
	for ( ;; )
	{
		if ( level.survivalRespawnTokens[team] <= 0 )
			return

		local waiting = null
		foreach ( p in GetPlayerArrayOfTeam( team ) )
		{
			if ( IsAlive( p ) || p.nv.survivalRespawnTime <= Time() )
				continue

			if ( waiting == null || p.nv.survivalRespawnTime > waiting.nv.survivalRespawnTime )
				waiting = p
		}

		if ( waiting == null )
			return

		Survival_SpendRespawnToken( waiting )
		Remote.CallFunction_NonReplay( waiting, "ServerCallback_Announcement", GetStringID( "#SURVIVAL_REVIVAL_BY_FRIEDLY" ), 0 )
	}
}

// Tells every player not on the wiped out team how many survivor teams are left
function NotifyTeamWipeout( WipeoutTeam )
{
	local TeamCount = 0
	for ( local i = TEAM_SURVIVAL0; i < TEAM_COUNT; ++i )
	{
		if ( i == WipeoutTeam )
			continue

		if ( GetTeamPlayerCount( i ) > 0 )
			TeamCount++
	}

	if ( TeamCount == 0 )
		return

	local PlayerArray = GetPlayerArray()
	foreach ( p in PlayerArray )
	{
		if ( p.GetTeam() == WipeoutTeam )
			continue

		Remote.CallFunction_NonReplay( p, "ServerCallback_SurvivalTeamWipeout", TeamCount )
	}
}

// Decides when and as what the dead player respawns (PlayerShouldObserve): right after the kill replay with a respawn token
// of his team, when the respawn timer is up without one while a teammate is alive, and as a Spectre once his whole team is
// dead.
function PlayerOnDeath( player, damageInfo )
{
	// the result is counted from the teams, so nobody changes team once the match is decided
	if ( GetGameState() >= eGameState.WinnerDetermined )
		return

	// a player who is leaving: OnPlayerDisconnected removed his data
	if ( !( player.GetPlayerIndex() in level.PlayerDatas ) )
		return

	print_digm( player.GetPlayerName() + " SourceId = " + damageInfo.GetDamageSourceIdentifier() + " Team = " + player.GetTeam() )
	print_digm( " IsTitanBuildStarted = " + player.IsTitanBuildStarted() + " IsTitanReady = " + player.IsTitanReady() + " TitanRespawnTime = " + player.GetTitanRespawnTime() )
	local currentTeam = player.GetTeam()

	if ( IsSurvivalTeam( currentTeam ) )
	{
		local ShouldChangeTeam = false
		if ( level.survivalRespawnTokens[currentTeam] > 0 )
		{
			Survival_SpendRespawnToken( player )
		}
		else
		{
			// a teammate who spent a respawn token is back after his kill replay
			local teammateAlive = false
			foreach ( p in GetPlayerArrayOfTeam( currentTeam ) )
			{
				if ( p == player )
					continue

				if ( IsAlive( p ) || Survival_IsRespawningWithToken( p ) )
					teammateAlive = true
			}

			if ( teammateAlive )
			{
				Survival_StartRespawnTimer( player )
			}
			else
			{
				// the whole team is dead: the teammates who sat out the respawn timer do not respawn as survivors either
				ShouldChangeTeam = true
				foreach ( p in GetPlayerArrayOfTeam( currentTeam ) )
				{
					if ( p.GetPlayerIndex() in level.PlayerDatas )
						level.PlayerDatas[p.GetPlayerIndex()].RespawnPending = false
					Survival_SetRespawnTime( p, 0 )
				}
			}
		}

		// the last team to die stays dead and loses, see CheckGameResult
		if ( !IsSurvivor() )
		{
			local TeamPlayers = GetPlayerArrayOfTeam( currentTeam )
			foreach ( p in TeamPlayers )
			{
				WaitRespawnForever( p )
			}
			return
		}

		if ( ShouldChangeTeam )
		{
			// from now on a player who connects gets no team of his own (Survival_PickTeam)
			level.survivalTeamWipedOut = true
			NotifyTeamWipeout( currentTeam )

			local TeamPlayers = GetPlayerArrayOfTeam( currentTeam )
			foreach ( p in TeamPlayers )
			{
				ChangeToSpectreTeam( p )
			}
		}
	}
	else
	{
		player.SetWeaponDrop( false )
		// the Spectre team respawns right after the kill replay
		Survival_RespawnAfterKillReplay( player )
	}
}

function ChangeToSpectreTeam( player )
{
	InitPlayerDatas( player )
	print_digm( player.GetPlayerName() + " postDeathThreadStartTime = " + player.s.postDeathThreadStartTime )
	Remote.CallFunction_UI( player, "ServerCallback_SurvivalCloseSkillMenu" )
	local titan = player.GetPetTitan()

	// the Titan the player called blows up
	if ( titan && IsAlive( titan ) )
	{
		local soul = titan.GetTitanSoul()
		local extraDeathInfo = {}
		extraDeathInfo.scriptType <- DF_TITAN_GIB
		extraDeathInfo.damageSourceId <- getconsttable().eDamageSourceId.suicide

		titan.Die( soul, soul, extraDeathInfo )
	}

	player.SetTeam( TEAM_SPECTRE )

	// a Spectre is no survivor. (A teammate who died with a life left and was still in his kill replay kept it in Titanfall
	// Online and counted as a survivor for the rest of the match.)
	level.PlayerDatas[player.GetPlayerIndex()].RespawnPending = false
	Survival_SetRespawnTime( player, 0 )

	// the objective of the Spectre team, if the evac is on
	ClearPlayerActiveObjective( player )
	SetCurrentTeamObjectiveForPlayer( player )

	// no Titan for a Spectre: the build is cancelled. (Titanfall Online set the time to a full build from now; this
	// client's HUD counts that down as a Titan on its way, so it gets -1, "no Titan being built".)
	player.SetTitanBuildStarted( false )
	player.SetTitanReady( false )
	player.SetTitanRespawnTime( -1 )

	local playerArray = GetPlayerArray()
	local findSurvivalTeam = false

	foreach ( p in playerArray )
	{
		if ( p.GetTeam() == TEAM_SPECTRE )
			continue

		findSurvivalTeam = true
		break
	}

	// with no survivor team left the match is over, so there is no respawn
	if ( findSurvivalTeam )
	{
		Survival_RespawnAfterKillReplay( player )
		print_digm( "ChangeDeathTime " + player.GetPlayerName() + " postDeathThreadStartTime = " + player.s.postDeathThreadStartTime )
	}
}

// The team a connecting player joins (Survival_PickTeam): a survivor team with room, a team of his own until the first team is
// wiped out, and the Spectre team after that, where he plays the rest of the match as a Spectre, as a survivor whose team was
// wiped out does. He is never left on the IMC or the Militia, which have no place in this mode, and is not kicked, so he can
// play. A survivor who left while he sat out the respawn timer sits out what was left of it when he comes back.
function OnPlayerConnected( player )
{
	local ThisTeam = player.GetTeam()
	local NewTeam = Survival_PickTeam( player )

	print_digm( player.GetPlayerName() + " Team = " + ThisTeam + " -> " + NewTeam )
	if ( NewTeam != ThisTeam )
	{
		// a team nobody is on any more starts over: the level of the players who left is not his
		if ( IsSurvivalTeam( NewTeam ) && GetTeamPlayerCount( NewTeam ) == 0 )
			InitTeamLevel( NewTeam )

		player.SetTeam( NewTeam )

		// the objective of the new team, if the evac is on
		ClearPlayerActiveObjective( player )
		SetCurrentTeamObjectiveForPlayer( player )
	}

	// the skill menu is in the UI script, which lives on from the last match: reset what it shows
	InitPlayerDatas( player )
	SendSkillState( player )

	if ( player.GetTeam() == TEAM_SPECTRE )
	{
		// his first spawn gets the game mode announcement, not the one of a team that was wiped out
		// (TrySurvivalModeAnnouncement)
		level.playerTeam[player.GetEntIndex()] <- TEAM_SPECTRE
	}
	else
	{
		SendRespawnTokens( player )
	}

	local uid = player.GetUID()
	if ( uid in level.survivalRespawnTimeOfLeavers )
	{
		local respawnTime = level.survivalRespawnTimeOfLeavers[uid]
		delete level.survivalRespawnTimeOfLeavers[uid]
		if ( IsSurvivalTeam( player.GetTeam() ) && respawnTime > Time() )
		{
			level.PlayerDatas[player.GetPlayerIndex()].RespawnPending = true
			player.s.respawnNotBeforeTime = respawnTime
			Survival_SetRespawnTime( player, respawnTime )
			printt( "Survival: " + player.GetPlayerName() + " came back, respawns in " + ( respawnTime - Time() ).tointeger() + " s" )
		}
	}
}

// The team for a player who connects, from TEAM_SURVIVAL0 to level.survivalLastTeam, in this order:
//   1. a team still in the match that is short of players (the players did not divide into full teams, or one left): a team
//      with one player of two, or one or two of three. His own team (a level change keeps it) goes first, then the first.
//   2. until the first team is wiped out (level.survivalTeamWipedOut), a team of his own: his own team if it has nobody else,
//      or the first team with nobody on it.
//   3. the Spectre team: a wiped out team has nobody left on it, and nobody starts a new team once the first one is gone.
// The players who connect at the start fill the teams one after the other this way.
function Survival_PickTeam( player )
{
	local ThisTeam = player.GetTeam()
	local shortTeam = null
	local emptyTeam = null

	for ( local team = TEAM_SURVIVAL0; team <= level.survivalLastTeam; ++team )
	{
		// the other players of the team
		local count = GetTeamPlayerCount( team )
		if ( team == ThisTeam )
			count--

		if ( count > 0 && count < level.survivalTeamSize )
		{
			if ( shortTeam == null || team == ThisTeam )
				shortTeam = team
		}
		else if ( count == 0 )
		{
			if ( emptyTeam == null || team == ThisTeam )
				emptyTeam = team
		}
	}

	if ( shortTeam != null )
		return shortTeam

	if ( !level.survivalTeamWipedOut && emptyTeam != null )
		return emptyTeam

	return TEAM_SPECTRE
}

// The data is by player index, so the next player to get this index must not find it
function OnPlayerDisconnected( player )
{
	if ( IsSurvivalTeam( player.GetTeam() ) && !IsAlive( player ) && player.nv.survivalRespawnTime > Time() )
		level.survivalRespawnTimeOfLeavers[ player.GetUID() ] <- player.nv.survivalRespawnTime

	local PlayerIndex = player.GetPlayerIndex()

	if ( PlayerIndex in level.PlayerDatas )
		delete level.PlayerDatas[PlayerIndex]

	if ( PlayerIndex in level.wallrun )
	{
		delete level.wallrun[PlayerIndex]
		delete level.doublejump[PlayerIndex]
		delete level.hacking[PlayerIndex]
	}

	level.playerTeam[player.GetEntIndex()] <- TEAM_INVALID
}

// Debug: prints the model of every player on the Spectre team every 2 seconds
function PrintSpectrePlayerModels()
{
	while ( true )
	{
		local SpectrePlayers = GetPlayerArrayOfTeam( TEAM_SPECTRE )
		foreach ( p in SpectrePlayers )
		{
			print_digm( p.GetPlayerName() + " Model = " + p.GetModelName() )
		}

		wait 2.0
	}
}

function InitTeamData()
{
	level.TeamLevel <- {}
	level.survivalRespawnTokens <- {}		// survivor team -> its respawn tokens
	for ( local i = TEAM_SURVIVAL0; i < TEAM_COUNT; ++i )
		InitTeamLevel( i )
}

// A team's level and respawn tokens, as at the start of the match. Also for a team a player starts after its last players
// left (Survival_PickTeam).
function InitTeamLevel( team )
{
	level.TeamLevel[team] <- {}
	level.TeamLevel[team].Lv <- 0
	level.TeamLevel[team].TeamPoint <- 0
	level.TeamLevel[team].MaxHP <- SURVIVAL_PILOT_HP_MAX
	level.TeamLevel[team].HealthRegen <- SURVIVAL_HEALTH_REGEN		// read by mp/_health_regen

	level.survivalRespawnTokens[team] <- SURVIVAL_RESPAWN_TOKENS_PER_PLAYER * level.survivalTeamSize
}

// Team XP for the kills of a survivor: AI Spectres, Titans and players of other teams
function Survival_OnPlayerOrNPCKilled( victim, attacker, damageInfo )
{
	if ( !( attacker.IsPlayer() ) )
		return

	local attackerTeam = attacker.GetTeam()
	local victimTeam = victim.GetTeam()

	if ( !IsSurvivalTeam( attackerTeam ) )
		return

	if ( victimTeam == attackerTeam )
		return

	if ( GetGameState() != eGameState.Playing )
		return

	local TeamPoint = 0
	local SkillPoint = 0
	if ( victim.IsTitan() )
		TeamPoint = SURVIVAL_POINT_TITAN
	else if ( victim.IsPlayer() )
	{
		TeamPoint = SURVIVAL_POINT_PLAYER
		SkillPoint = SURVIVAL_SKILL_POINT_PLAYER
	}
	else
		TeamPoint = SURVIVAL_POINT_SPECTRE

	AddPoint( attackerTeam, TeamPoint, SkillPoint )
}

function AddPoint( TeamNumber, TeamPoint, SkillPoint )
{
	level.TeamLevel[TeamNumber].TeamPoint += TeamPoint
	local TeamLv = level.TeamLevel[TeamNumber].Lv
	local Players = GetPlayerArrayOfTeam( TeamNumber )
	if ( level.TeamLevel[TeamNumber].TeamPoint >= level.TeamLevelPoint[TeamLv] )
	{
		local RestPoint = level.TeamLevel[TeamNumber].TeamPoint - level.TeamLevelPoint[TeamLv]
		level.TeamLevel[TeamNumber].TeamPoint = RestPoint
		level.TeamLevel[TeamNumber].Lv++
		SkillPoint += SURVIVAL_SKILL_POINT_LEVEL_UP

		foreach ( player in Players )
		{
			LevelCheck( player, level.TeamLevel[TeamNumber].Lv, false )
		}
	}

	foreach ( player in Players )
	{
		SendTeamPoint( player )

		if ( SkillPoint > 0 )
		{
			IncreaseSkillPoint( player, SkillPoint )
			if ( level.PlayerDatas[player.GetPlayerIndex()].IsAutoTech )
			{
				UseSkillPointByAuto( player )
			}
		}
	}
}

// Tells the player the XP, the XP needed for the next level and the level of his team
function SendTeamPoint( player )
{
	local TeamLevel = level.TeamLevel[player.GetTeam()]
	Remote.CallFunction_NonReplay( player, "ServerCallback_TeamPointChanged", TeamLevel.TeamPoint, level.TeamLevelPoint[TeamLevel.Lv], TeamLevel.Lv )
}

function OnSpawnSpectre( spectre )
{
	spectre.SetMaxHealth( SURVIVAL_SPECTRE_HP_MAX + level.SpectreAddedHP )
	spectre.SetHealth( SURVIVAL_SPECTRE_HP_MAX + level.SpectreAddedHP )
}

// The evac of the epilogue, or the one already called (a single team left). True while it runs.
function Survival_RunEpilogueEvac()
{
	if ( !level.survivalEvacCalled )
	{
		printt( "Survival: time limit, the epilogue evac for every team left" )
		thread SurvivalEvacMain()	// decides whether it runs before its first wait
	}

	return level.survivalEvacRunning
}

// A player's Titan (the Titanfall skill) gets SURVIVAL_PLAYER_TITAN_HULL_SCALE of its hull health. Its boss player is set
// after the spawn; the AI Titans have none. The mark is on the soul, which stays with the Titan through embarking and
// disembarking: the npc_titan made at a disembark has the halved health already (TransferHealth).
function Survival_OnTitanSpawned( titan )
{
	thread Survival_ScalePlayerTitanHull( titan )
}

function Survival_ScalePlayerTitanHull( titan )
{
	WaitEndFrame()

	if ( !IsValid( titan ) )
		return

	local soul = titan.GetTitanSoul()
	local boss = titan.GetBossPlayer()
	if ( !IsValid( soul ) || "survivalHullScaled" in soul.s || !IsValid( boss ) || !boss.IsPlayer() )
		return

	soul.s.survivalHullScaled <- true
	local maxHealth = ( titan.GetMaxHealth() * SURVIVAL_PLAYER_TITAN_HULL_SCALE ).tointeger()
	printt( "Survival: " + boss.GetPlayerName() + "'s Titan hull " + titan.GetMaxHealth() + " -> " + maxHealth )
	titan.SetMaxHealth( maxHealth )
	titan.SetHealth( min( titan.GetHealth(), maxHealth ) )
}

function Survival_OnTitanBecomesPilot( player, npc_titan )
{
	UpdateMaxHP( player )
}

// Tells the player how many respawn tokens his team has
function SendRespawnTokens( player )
{
	local team = player.GetTeam()
	if ( IsSurvivalTeam( team ) )
		Remote.CallFunction_NonReplay( player, "ServerCallback_RespawnTokensChanged", level.survivalRespawnTokens[team] )
}

function SendTeamRespawnTokens( team )
{
	foreach ( p in GetPlayerArrayOfTeam( team ) )
		SendRespawnTokens( p )
}

// A respawn token on the ground is for the team of the player who takes it. A teammate who sits out the respawn timer
// spends it at once.
function Survival_TakeRespawnTokenItem( player )
{
	local team = player.GetTeam()
	level.survivalRespawnTokens[team]++
	printt( "Survival: " + player.GetPlayerName() + " took a respawn token, team " + team + " has " + level.survivalRespawnTokens[team] )

	foreach ( p in GetPlayerArrayOfTeam( team ) )
	{
		if ( p != player && IsAlive( p ) )
			Remote.CallFunction_NonReplay( p, "ServerCallback_Announcement", GetStringID( "#SURVIVAL_ITEM_LIFE_BY_FRIEDLY" ), 0 )
	}

	SendTeamRespawnTokens( team )
	Survival_SpendTokensOnWaitingPlayers( team )
}

function InitPlayerDatas( player )
{
	local PlayerIndex = player.GetPlayerIndex()
	if ( !( PlayerIndex in level.PlayerDatas ) )
	{
		local SkillPoint = level.survivalCheatOn ? 100 : SURVIVAL_SKILL_POINT_INIT
		level.PlayerDatas[PlayerIndex] <- {}
		level.PlayerDatas[PlayerIndex].RespawnPending <- false			// dead and due to respawn as a survivor: IsSurvivor
		level.PlayerDatas[PlayerIndex].IsEnableTitanBuild <- false
		level.PlayerDatas[PlayerIndex].tactical <- null					// the tactical ability of the tech type, null until it is chosen
		level.PlayerDatas[PlayerIndex].ordnance <- null
		level.PlayerDatas[PlayerIndex].TotalSkillPoint <- SkillPoint + 1	// the tech type counts as one point earned and spent
		level.PlayerDatas[PlayerIndex].RemainingSkillPoint <- SkillPoint
		level.PlayerDatas[PlayerIndex].LearnedSkills <- []					// skill codes, the tech type ( 1 to 3 ) first
		level.PlayerDatas[PlayerIndex].AddedMaxHP <- 0
		level.PlayerDatas[PlayerIndex].MoveSpeedScale <- SURVIVAL_MOVE_SPEED_BASE
		level.PlayerDatas[PlayerIndex].PrimaryWeapon <- ""
		level.PlayerDatas[PlayerIndex].PrimaryMods <- []
		level.PlayerDatas[PlayerIndex].Offhand0Mods <- []
		level.PlayerDatas[PlayerIndex].Offhand1Mods <- []
		level.PlayerDatas[PlayerIndex].EnableTitanOffhand0 <- false
		level.PlayerDatas[PlayerIndex].EnableTitanOffhand1 <- false
		level.PlayerDatas[PlayerIndex].Passives <- []						// the Pilot Kits of the skills, by passive ref
		level.PlayerDatas[PlayerIndex].MinionDetector <- false
		level.PlayerDatas[PlayerIndex].IsAutoTech <- false
		level.PlayerDatas[PlayerIndex].AutoTechIndex <- 0
		level.PlayerDatas[PlayerIndex].AutoTechList <- null
		level.PlayerDatas[PlayerIndex].SkillMenuOpened <- false			// the skill menu was opened for the tech type pick
	}
}

function EnableTitanBuild( player )
{
	print_digm( "Start!!!" )
	local PlayerIndex = player.GetPlayerIndex()
	level.PlayerDatas[PlayerIndex].IsEnableTitanBuild = true

	// the first Titanfall skill of the match: the Charge Rifle and the Sidewinder lie on the ground more often (_gamemode_survival_item)
	if ( !level.survivalTitanSkillLearned )
	{
		level.survivalTitanSkillLearned = true
		printt( "Survival: " + player.GetPlayerName() + " learned Titanfall first, more Charge Rifles and Sidewinders on the ground" )
	}

	player.SetTitanRespawnTime( Time() + player.GetTitanBuildTime() )

	StartTitanBuildProgress( player )
	Remote.CallFunction_NonReplay( player, "ServerCallback_UpdateTitanModeHUD" )
}

// The START event of the Titan build rule: nobody builds a Titan before learning the skill
function OnStartTitanBuildProgress( player, forceBuild )
{
	print_digm( "Start!!! forceBuild = " + forceBuild )
	local PlayerIndex = player.GetPlayerIndex()
	InitPlayerDatas( player )

	if ( forceBuild )
		level.PlayerDatas[PlayerIndex].IsEnableTitanBuild = true

	if ( !level.PlayerDatas[PlayerIndex].IsEnableTitanBuild )
	{
		player.SetTitanBuildStarted( false )
		player.SetTitanReady( false )
		player.SetTitanRespawnTime( -1 )
	}
	else
		player.SetTitanRespawnTime( Time() + player.GetTitanBuildTime() )
}

// A client command argument as a number: null unless it is one to three digits
function GetSkillCommandInt( arg )
{
	if ( arg.len() < 1 || arg.len() > 3 )
		return null

	foreach ( character in arg )
	{
		if ( character < '0' || character > '9' )
			return null
	}

	return arg.tointeger()
}

// The scoreboard key asks for the skill menu: a survivor's skills, or what a Spectre's two abilities do
function ClientCommand_SurvivalSkillMenu( player, ... )
{
	if ( player.GetTeam() == TEAM_SPECTRE )
	{
		Remote.CallFunction_UI( player, "ServerCallback_SurvivalOpenSkillMenu", 1 )
		return true
	}

	if ( !IsSurvivalTeam( player.GetTeam() ) )
		return true

	InitPlayerDatas( player )
	SendSkillState( player )
	Remote.CallFunction_UI( player, "ServerCallback_SurvivalOpenSkillMenu", 0 )
	return true
}

// SelectTechtree <0|1|2> <true|false>: the tech type ( eTechType ) and whether the points are spent automatically.
// Every answer sends the skill state, which the menu waits for after a click.
function ClientCommand_SelectTechtree( player, ... )
{
	if ( vargc != 2 )
		return false

	if ( !IsSurvivalTeam( player.GetTeam() ) )
		return false

	InitPlayerDatas( player )

	local TechType = GetSkillCommandInt( vargv[0] )
	local IsValidAutoTech = vargv[1] == "true" || vargv[1] == "false"
	local IsValidTechType = TechType != null && TechType >= eTechType.Assassin && TechType <= eTechType.SuperHuman

	// once only
	if ( !IsValidTechType || !IsValidAutoTech || level.PlayerDatas[player.GetPlayerIndex()].tactical != null )
	{
		SendSkillState( player )
		return false
	}

	local IsAutoTech = vargv[1] == "true"
	print_digm( "TechType = " + TechType + " IsAutoTech = " + IsAutoTech )

	SelectTechtree( player, TechType, IsAutoTech )
	return true
}

function SelectTechtree( player, TechType, IsAutoTech )
{
	local Types = ["mp_ability_cloak", "mp_ability_sonar", "mp_ability_heal"]
	local PlayerIndex = player.GetPlayerIndex()
	level.PlayerDatas[PlayerIndex].tactical = Types[TechType]

	if ( IsAlivePilot( player ) )
	{
		if ( IsValid( player.GetOffhandWeapon( 1 ) ) )
			player.TakeOffhandWeapon( 1 )

		player.GiveOffhandWeapon( Types[TechType], 1 )
	}

	level.PlayerDatas[PlayerIndex].LearnedSkills.append( TechType + 1 )		// the skill codes of the tech types are 1 to 3
	level.PlayerDatas[PlayerIndex].IsAutoTech = IsAutoTech
	if ( IsAutoTech )
	{
		level.PlayerDatas[PlayerIndex].AutoTechList = level.AutoTechOrder[Types[TechType]]
		if ( level.PlayerDatas[PlayerIndex].RemainingSkillPoint > 0 )
		{
			UseSkillPointByAuto( player )
		}
	}

	SendSkillState( player )
}

// Tells the skill menu of the player the points left, the points earned and the learned skills: bit ( skill code - 1 )
// of the mask for each. Replaces Titanfall Online's SendSkillPoint and its ServerCallback_AllowSkill.
function SendSkillState( player )
{
	if ( !IsValid( player ) )
		return

	local PlayerData = level.PlayerDatas[player.GetPlayerIndex()]
	local LearnedMask = 0
	foreach ( skill in PlayerData.LearnedSkills )
		LearnedMask = LearnedMask | ( 1 << ( skill - 1 ) )

	Remote.CallFunction_UI( player, "ServerCallback_SurvivalSkillState", PlayerData.RemainingSkillPoint, PlayerData.TotalSkillPoint, LearnedMask )
}

function IsLearnedSkill( player, SkillCode )
{
	foreach ( skill in level.PlayerDatas[player.GetPlayerIndex()].LearnedSkills )
	{
		if ( skill == SkillCode )
			return true
	}

	return false
}

// Spends the points left on the next skills of the auto-spend order of the tech type
function UseSkillPointByAuto( player )
{
	local PlayerIndex = player.GetPlayerIndex()
	local TechList = level.PlayerDatas[PlayerIndex].AutoTechList

	while ( level.PlayerDatas[PlayerIndex].RemainingSkillPoint > 0 )
	{
		if ( level.PlayerDatas[PlayerIndex].AutoTechIndex >= TechList.len() )
		{
			print_digm( "AutoTechIndex = " + level.PlayerDatas[PlayerIndex].AutoTechIndex + " TechList Count = " + TechList.len() )
			break
		}

		local SkillCode = TechList[level.PlayerDatas[PlayerIndex].AutoTechIndex++]

		// learned by hand in the menu
		if ( IsLearnedSkill( player, SkillCode ) )
			continue

		UnLockSkillByCode( player, SkillCode )
	}
}

function IncreaseSkillPoint( player, SkillPoint )
{
	local PlayerIndex = player.GetPlayerIndex()
	level.PlayerDatas[PlayerIndex].RemainingSkillPoint += SkillPoint
	if ( SkillPoint > 0 )
		level.PlayerDatas[PlayerIndex].TotalSkillPoint += SkillPoint
	print_digm( "SkillPoint = " + SkillPoint + " Remaining = " + level.PlayerDatas[PlayerIndex].RemainingSkillPoint + " Total = " + level.PlayerDatas[PlayerIndex].TotalSkillPoint )
	SendSkillState( player )
}

function EnableDoubleJump( player )
{
	level.doublejump[player.GetPlayerIndex()] <- true
	player.SetDoubleJump( true )
	print_digm( player.GetPlayerName() )
}

// SpeedScale is added to the move speed scale of the player: SURVIVAL_MOVE_SPEED_BASE at the start, 0 with Move Speed 2
function SetPlayerMoveSpeedScale( player, SpeedScale )
{
	local PlayerIndex = player.GetPlayerIndex()
	level.PlayerDatas[PlayerIndex].MoveSpeedScale = SpeedScale
	SetMoveSpeedScaleAdd( player, SpeedScale )
	print_digm( player.GetPlayerName() + " SpeedScale = " + SpeedScale )
}

function EnableWallRun( player )
{
	level.wallrun[player.GetPlayerIndex()] <- true
	player.SetWallRun( true )
	print_digm( player.GetPlayerName() )
}

function UpdateMaxHP( player )
{
	if ( IsValid( player ) && !player.IsTitan() )
	{
		local ThisTeam = player.GetTeam()
		if ( !( ThisTeam in level.TeamLevel ) )
			return

		local PlayerIndex = player.GetPlayerIndex()
		local MaxHP = level.TeamLevel[ThisTeam].MaxHP + level.PlayerDatas[PlayerIndex].AddedMaxHP
		player.SetMaxHealth( MaxHP )
		if ( IsAlive( player ) )
		{
			player.SetHealth( MaxHP )

			if ( level.survivalCheatOn )
			{
				SetMoveSpeedScaleAdd( player, 0.2 )
			}
		}
	}
}

function IncreaseMaxHP( player, AddedMaxHP )
{
	local PlayerIndex = player.GetPlayerIndex()
	level.PlayerDatas[PlayerIndex].AddedMaxHP = AddedMaxHP
	print_digm( player.GetPlayerName() + " AddedMaxHP = " + AddedMaxHP )

	UpdateMaxHP( player )
}

// Takes the primary weapon of the player and gives WeaponName with the primary weapon mods of his skills
function GivePrimaryWeapon( player, WeaponName )
{
	if ( !IsAlivePilot( player ) )
		return

	local Weapon = GetPrimaryWeapon( player )
	local takeWeaponName = ""
	local attachments = []
	if ( IsValid( Weapon ) )
	{
		takeWeaponName = Weapon.GetClassname()
		// the weapon given again for the mods of a new skill keeps the sight and the mod it has on it
		if ( takeWeaponName == WeaponName )
			attachments = SurvivalLoot_GetAttachments( Weapon )
		player.TakeWeapon( takeWeaponName )
	}
	else if ( player.GetMainWeapons().len() >= 2 )
	{
		// a player has two guns: without a primary, his Hammond makes room for it (an anti-Titan weapon is his other gun)
		foreach ( weapon in player.GetMainWeapons() )
		{
			if ( weapon.GetClassname() == SURVIVAL_SPAWN_PISTOL )
			{
				takeWeaponName = SURVIVAL_SPAWN_PISTOL
				player.TakeWeapon( takeWeaponName )
				break
			}
		}
	}

	thread GiveWeapon( player, WeaponName, takeWeaponName, SurvivalLoot_GetWeaponMods( player, WeaponName, attachments ) )

	print_digm( player.GetPlayerName() )
}

function GiveOrdnanceWeapon( player, WeaponName )
{
	local PlayerIndex = player.GetPlayerIndex()
	level.PlayerDatas[PlayerIndex].ordnance = WeaponName

	if ( !IsAlivePilot( player ) )
		return

	local Weapon = player.GetOffhandWeapon( 0 )
	if ( IsValid( Weapon ) )
	{
		player.TakeOffhandWeapon( 0 )
	}

	player.GiveOffhandWeapon( WeaponName, 0, level.PlayerDatas[PlayerIndex].Offhand0Mods )

	print_digm( player.GetPlayerName() )
}

function EnableHacking( player )
{
	level.hacking[player.GetPlayerIndex()] <- true
	player.SetHacking( true )

	print_digm( player.GetPlayerName() )
}

// The primary weapon the player spawns with from now on
function SetPrimaryWeapon( player, WeaponName )
{
	local PlayerIndex = player.GetPlayerIndex()
	level.PlayerDatas[PlayerIndex].PrimaryWeapon = WeaponName

	print_digm( player.GetPlayerName() )
}

// The player keeps the ordnance ( index 0 ) or the tactical ability ( index 1 ) of his Titan, see Survival_OnPilotBecomesTitan
function EnableTitanOffhand( player, index )
{
	local PlayerIndex = player.GetPlayerIndex()
	if ( index == 0 )
	{
		level.PlayerDatas[PlayerIndex].EnableTitanOffhand0 = true
	}
	else if ( index == 1 )
	{
		level.PlayerDatas[PlayerIndex].EnableTitanOffhand1 = true
	}

	print_digm( player.GetPlayerName() )
}

// A Pilot Kit of a skill (the tech types' second skill: Stealth Kit, Run & Gun), for one life: ApplySkillsOnRespawn gives it
// again at every spawn
function GiveSkillPassive( player, PassiveRef )
{
	local PlayerIndex = player.GetPlayerIndex()
	level.PlayerDatas[PlayerIndex].Passives.append( PassiveRef )

	if ( IsAlivePilot( player ) )
		GivePassiveLifeLong( player, PassiveBitfieldFromEnum( PassiveRef ) )

	print_digm( player.GetPlayerName() + " " + PassiveRef )
}

function EnableMinionDetector( player )
{
	level.PlayerDatas[player.GetPlayerIndex()].MinionDetector = true

	if ( IsAlivePilot( player ) )
		thread MinionDetectorThink( player )
}

// While the survivor lives: the AI within SURVIVAL_MINION_DETECTOR_RADIUS of him are on his minimap, the others as by
// default. As the Minion Detector Pilot Kit does for every AI (UpdateMinimapStatus in _passives.nut).
function MinionDetectorThink( player )
{
	player.EndSignal( "OnDeath" )
	player.EndSignal( "Disconnected" )

	local shown = {}	// the AI shown to the player
	OnThreadEnd(
		function() : ( player, shown )
		{
			if ( !IsValid( player ) )
				return

			foreach ( npc, _ in shown )
			{
				if ( IsValid( npc ) )
					npc.Minimap_DisplayDefault( TEAM_INVALID, player )
			}
		}
	)

	local radiusSqr = SURVIVAL_MINION_DETECTOR_RADIUS * SURVIVAL_MINION_DETECTOR_RADIUS
	while ( true )
	{
		local origin = player.GetOrigin()
		local ai = GetNPCArrayByClass( "npc_soldier" )
		ai.extend( GetNPCArrayByClass( "npc_spectre" ) )

		foreach ( npc in ai )
		{
			local inRange = Distance2DSqr( npc.GetOrigin(), origin ) <= radiusSqr && !ShouldPreventFriendlyFire( npc, player )
			if ( inRange && !( npc in shown ) )
			{
				npc.Minimap_AlwaysShow( TEAM_INVALID, player )
				shown[ npc ] <- true
			}
			else if ( !inRange && npc in shown )
			{
				npc.Minimap_DisplayDefault( TEAM_INVALID, player )
				delete shown[ npc ]
			}
		}

		foreach ( npc, _ in clone shown )
		{
			if ( !IsValid( npc ) )
				delete shown[ npc ]
		}

		wait SURVIVAL_MINION_DETECTOR_PERIOD
	}
}

// Runs the script_string of a skill ( _survival_skill_tree.nut )
function ApplySkill_ScriptString( player, ScriptString )
{
	local Cmd = split( ScriptString, " " )
	switch ( Cmd[0] )
	{
		case "SetMoveSpeed":
		{
			SetPlayerMoveSpeedScale( player, Cmd[1].tofloat() )
			break
		}
		case "EnableDoubleJump":
		{
			EnableDoubleJump( player )
			break
		}
		case "EnableWallRun":
		{
			EnableWallRun( player )
			break
		}
		case "IncreaseMaxHP":
		{
			IncreaseMaxHP( player, Cmd[1].tointeger() )
			break
		}
		case "SetPrimaryWeapon":
		{
			SetPrimaryWeapon( player, Cmd[1] )
			break
		}
		case "GiveOffhand0":
		{
			GiveOrdnanceWeapon( player, Cmd[1] )
			break
		}
		case "EnableTitan":
		{
			EnableTitanBuild( player )
			break
		}
		case "EnableTitanOffhand0":
		{
			EnableTitanOffhand( player, 0 )
			break
		}
		case "EnableTitanOffhand1":
		{
			EnableTitanOffhand( player, 1 )
			break
		}
		case "EnableHacking":
		{
			EnableHacking( player )
			break
		}
		case "GivePassive":
		{
			GiveSkillPassive( player, Cmd[1] )
			break
		}
		case "EnableMinionDetector":
		{
			EnableMinionDetector( player )
			break
		}
	}
}

function ApplyModsPrimary( player )
{
	if ( !IsAlivePilot( player ) )
		return

	local Weapon = GetPrimaryWeapon( player )
	if ( IsValid( Weapon ) )
	{
		GivePrimaryWeapon( player, Weapon.GetClassname() )
	}
}

function SetModsPrimary( player, Mods )
{
	local PlayerIndex = player.GetPlayerIndex()
	foreach ( m in Mods )
	{
		level.PlayerDatas[PlayerIndex].PrimaryMods.append( m )
	}

	ApplyModsPrimary( player )

	print_digm( player.GetPlayerName() + " Mods[0] = " + Mods[0] )
}

function ApplyModsOffhand0( player )
{
	if ( !IsAlivePilot( player ) )
		return

	local Weapon = player.GetOffhandWeapon( 0 )
	if ( IsValid( Weapon ) )
	{
		local WeaponName = Weapon.GetClassname()
		player.TakeOffhandWeapon( 0 )
		player.GiveOffhandWeapon( WeaponName, 0, level.PlayerDatas[player.GetPlayerIndex()].Offhand0Mods )
	}
}

function SetModsOffhand0( player, Mods )
{
	local PlayerIndex = player.GetPlayerIndex()
	foreach ( m in Mods )
	{
		level.PlayerDatas[PlayerIndex].Offhand0Mods.append( m )
	}

	ApplyModsOffhand0( player )

	print_digm( player.GetPlayerName() + " Mods[0] = " + Mods[0] )
}

function ApplyModsOffhand1( player )
{
	if ( !IsAlivePilot( player ) )
		return

	local Weapon = player.GetOffhandWeapon( 1 )
	if ( IsValid( Weapon ) )
	{
		local WeaponName = Weapon.GetClassname()
		player.TakeOffhandWeapon( 1 )
		player.GiveOffhandWeapon( WeaponName, 1, level.PlayerDatas[player.GetPlayerIndex()].Offhand1Mods )
	}
}

function SetModsOffhand1( player, Mods )
{
	local PlayerIndex = player.GetPlayerIndex()
	foreach ( m in Mods )
	{
		level.PlayerDatas[PlayerIndex].Offhand1Mods.append( m )
	}

	ApplyModsOffhand1( player )

	print_digm( player.GetPlayerName() + " Mods[0] = " + Mods[0] )
}

// Runs the mod_string of a skill ( _survival_skill_tree.nut ): "<primary|offhand0|offhand1> <weapon mod> ..."
function ApplySkill_ModString( player, ModString )
{
	local Cmd = split( ModString, " " )
	local Mods = []
	for ( local i = 1; i < Cmd.len(); ++i )
	{
		Mods.append( Cmd[i] )
	}

	if ( Mods.len() == 0 )
		return

	switch ( Cmd[0] )
	{
		case "primary":
		{
			SetModsPrimary( player, Mods )
			break
		}
		case "offhand0":
		{
			SetModsOffhand0( player, Mods )
			break
		}
		case "offhand1":
		{
			SetModsOffhand1( player, Mods )
			break
		}
	}
}

// Learns the skill for one skill point. The callers check that it can be learned.
function UnLockSkillByCode( player, SkillCode )
{
	print_digm( player.GetPlayerName() + " SkillCode = " + SkillCode )

	local PlayerIndex = player.GetPlayerIndex()
	level.PlayerDatas[PlayerIndex].LearnedSkills.append( SkillCode )
	IncreaseSkillPoint( player, -1 )

	local ScriptString = level.SkillTreeTable[SkillCode].script_string
	if ( ScriptString.len() > 0 )
	{
		ApplySkill_ScriptString( player, ScriptString )
	}
	else
	{
		local ModString = level.SkillTreeTable[SkillCode].mod_string
		ApplySkill_ModString( player, ModString )
	}
}

function IsPreconditionSkill( player, SkillCode )
{
	local PreSkillCode = level.SkillTreeTable[SkillCode].precondition_skill
	if ( PreSkillCode == 0 )
		return true

	local IsFound = IsLearnedSkill( player, PreSkillCode )
	print_digm( "IsFound = " + IsFound + " SkillCode = " + SkillCode )
	return IsFound
}

// UnLockSkill <skill code>. The rules are those the skill menu shows: a tech type is chosen, the skill is not learned
// yet, the skill before it is, used_skill_point points are spent (the tech type and each learned skill count as one) and
// there is a point left. Every answer sends the skill state, which the menu waits for after a click.
function ClientCommand_UnLockSkill( player, ... )
{
	if ( vargc != 1 )
		return false

	if ( !IsSurvivalTeam( player.GetTeam() ) )
		return false

	InitPlayerDatas( player )

	local SkillCode = GetSkillCommandInt( vargv[0] )
	local PlayerData = level.PlayerDatas[player.GetPlayerIndex()]

	// codes 1 to 3 are the tech types, which SelectTechtree gives
	local CanLearn = SkillCode != null && SkillCode > eTechType.SuperHuman + 1 && SkillCode in level.SkillTreeTable
	CanLearn = CanLearn && PlayerData.tactical != null
	CanLearn = CanLearn && !IsLearnedSkill( player, SkillCode )
	CanLearn = CanLearn && PlayerData.RemainingSkillPoint > 0
	CanLearn = CanLearn && IsPreconditionSkill( player, SkillCode )
	CanLearn = CanLearn && PlayerData.LearnedSkills.len() >= level.SkillTreeTable[SkillCode].used_skill_point

	if ( !CanLearn )
	{
		SendSkillState( player )
		return false
	}

	UnLockSkillByCode( player, SkillCode )
	return true
}

// Gives a survivor what his skills give, at every spawn
function ApplySkillsOnRespawn( player )
{
	local PlayerIndex = player.GetPlayerIndex()
	SetMoveSpeedScaleAdd( player, level.PlayerDatas[PlayerIndex].MoveSpeedScale )

	local Primary = level.PlayerDatas[PlayerIndex].PrimaryWeapon
	if ( Primary.len() > 0 )
	{
		player.GiveWeapon( Primary, level.PlayerDatas[PlayerIndex].PrimaryMods )
		player.SetActiveWeapon( Primary )
	}

	local Offhand0 = player.GetOffhandWeapon( 0 )
	if ( IsValid( Offhand0 ) )
	{
		player.TakeOffhandWeapon( 0 )
	}
	local Ordnance = level.PlayerDatas[PlayerIndex].ordnance
	if ( Ordnance != null && Ordnance.len() > 0 )
	{
		player.GiveOffhandWeapon( Ordnance, 0, level.PlayerDatas[PlayerIndex].Offhand0Mods )
	}
	else
	{
		// no ordnance skill: a frag grenade without ammo
		player.GiveOffhandWeapon( "mp_weapon_frag_grenade", 0 )
		Offhand0 = player.GetOffhandWeapon( 0 )
		Offhand0.SetWeaponPrimaryAmmoCount( 0 )
		Offhand0.SetWeaponPrimaryClipCount( 0 )
	}

	local Tactical = level.PlayerDatas[PlayerIndex].tactical
	if ( Tactical != null && Tactical.len() > 0 )
	{
		if ( IsValid( player.GetOffhandWeapon( 1 ) ) )
			player.TakeOffhandWeapon( 1 )

		player.GiveOffhandWeapon( Tactical, 1, level.PlayerDatas[PlayerIndex].Offhand1Mods )
	}

	// the Pilot Kits are the skills' (GiveSkillPassive), not the ones of the player's own loadout (OnSpawned_GivePassiveLifeLong_Pilot)
	TakeAllPassives( player )
	foreach ( PassiveRef in level.PlayerDatas[PlayerIndex].Passives )
		GivePassiveLifeLong( player, PassiveBitfieldFromEnum( PassiveRef ) )

	if ( level.PlayerDatas[PlayerIndex].MinionDetector )
		thread MinionDetectorThink( player )
}

// A Titan has its ordnance and its tactical ability only with the skills for them
function Survival_OnPilotBecomesTitan( player, titan )
{
	print_digm( player.GetPlayerName() )

	local PlayerIndex = player.GetPlayerIndex()
	if ( level.PlayerDatas[PlayerIndex].EnableTitanOffhand0 == false && IsValid( player.GetOffhandWeapon( 0 ) ) )
	{
		player.TakeOffhandWeapon( 0 )
	}

	if ( level.PlayerDatas[PlayerIndex].EnableTitanOffhand1 == false && IsValid( player.GetOffhandWeapon( 1 ) ) )
	{
		player.TakeOffhandWeapon( 1 )
	}
}

// After SURVIVAL_SPECTRE_UPGRADE_TIME the new AI Spectres are Militia assault Spectres with 250 more health
function UpgradeSpectre()
{
	wait SURVIVAL_SPECTRE_UPGRADE_TIME

	print_digm( "Start!!!" )
	level.SpectreModel = MILITIA_SPECTRE_MODEL
	level.SpectreAddedHP = 250
}

// player.nv.survivalTitanTime, which a player's teammates see his Titan by (client/cl_gamemode_survival_hud.nut): a client
// knows the Titan build of its own player only. The build is set from many places (the Titanfall skill, a respawn, every
// kill that shortens it), so it is looked up here.
function UpdateTitanTimes()
{
	for ( ;; )
	{
		foreach ( player in GetPlayerArray() )
		{
			local titanTime = -1.0
			if ( player.IsTitanReady() )
				titanTime = 0.0
			else if ( player.IsTitanBuildStarted() )
				titanTime = player.GetTitanRespawnTime()

			if ( player.nv.survivalTitanTime != titanTime )
				player.nv.survivalTitanTime = titanTime
		}

		wait 0.5
	}
}

// level.TeleportTarget, where mp_ability_teleport takes a Spectre player: the living Spectre player closest to a
// living survivor
function UpdateTeleportTarget()
{
	while ( true )
	{
		local SpectrePlayers = GetPlayerArrayOfTeam( TEAM_SPECTRE )
		local BestDistSqr = 100000000
		level.TeleportTarget = null
		foreach ( sp in SpectrePlayers )
		{
			if ( IsAlive( sp ) == false )
				continue

			local MinDistSqr = 100000000
			local Players = GetPlayerArray()
			local Pos = sp.GetOrigin()
			foreach ( p in Players )
			{
				if ( sp == p || p.GetTeam() == TEAM_SPECTRE || IsAlive( p ) == false )
					continue

				local ThisDistSqr = ( Pos - p.GetOrigin() ).LengthSqr()
				if ( MinDistSqr > ThisDistSqr )
				{
					MinDistSqr = ThisDistSqr
				}
			}

			if ( BestDistSqr > MinDistSqr )
			{
				BestDistSqr = MinDistSqr
				level.TeleportTarget = sp
			}
		}
		wait SURVIVAL_TELEPORT_UPDATE_PERIOD
	}
}
