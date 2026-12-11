// Survival: the AI Titans of the Spectre team. One drops AI_TITAN_SPAWN_DELAY seconds into the match and two more
// AI_TITAN_SPAWN_DELAY2 seconds later. A destroyed one comes back after AI_TITAN_RESPAWN_DELAY seconds.

const AI_TITAN_SPAWN_DELAY = 60
const AI_TITAN_SPAWN_DELAY2 = 300		// counted from AI_TITAN_SPAWN_DELAY: the two later Titans drop at 6 minutes
const AI_TITAN_RESPAWN_DELAY = 30

// GameStateEnter callback of the Playing state
function SpawnAITitan()
{
	thread SpawnAITitanInternal()
}

function SpawnAITitanInternal()
{
	wait AI_TITAN_SPAWN_DELAY

	// Titanfall Online's Titan class was titan_stryder_tier0
	delaythread( 1.3 ) CallAITitan( TEAM_SPECTRE, "#NPC_CUSTOM_ATDM_PILOT_1", "titan_stryder", "mp_titanweapon_xo16", false, 0 )
	delaythread( AI_TITAN_SPAWN_DELAY2 + 1.5 ) CallAITitan( TEAM_SPECTRE, "#NPC_CUSTOM_ATDM_PILOT_3", "titan_stryder", "mp_titanweapon_rocket_launcher", false, 1 )
	delaythread( AI_TITAN_SPAWN_DELAY2 + 2.4 ) CallAITitan( TEAM_SPECTRE, "#NPC_CUSTOM_ATDM_PILOT_4", "titan_stryder", "mp_titanweapon_xo16", false, 1 )
}

function RespawnCheck( titan, team, title, titanSettings, titanWeapon )
{
	local soul = titan.GetTitanSoul()

	for ( ;; )
	{
		if ( !IsValid( soul ) )
			break

		wait 1.0
	}

	wait AI_TITAN_RESPAWN_DELAY

	// no more Titans once the match is decided
	if ( GetGameState() != eGameState.Playing )
		return

	CallAITitan( team, title, titanSettings, titanWeapon, true )
}

// Drops an AI Titan for the team, as mp/atdm.nut does. The first drop of a Titan is at Titan start point spawnpointIdx
// of the team, a respawn at a random Titan spawn point.
function CallAITitan( team, title, titanSettings, titanWeapon, isRespawn, spawnpointIdx = 0 )
{
	local spawnpoint = null

	if ( isRespawn == false )
	{
		local startSpawnpoints = SpawnPoints_GetTitanStart( team )
		if ( spawnpointIdx < startSpawnpoints.len() )
			spawnpoint = startSpawnpoints[spawnpointIdx]
	}

	// A respawn, or a map without that start point: the retail maps have Titan start points for the IMC and the Militia
	// only, where Titanfall Online gave up the drop.
	if ( spawnpoint == null )
	{
		local respawnPoints = SpawnPoints_GetTitan()
		if ( !respawnPoints.len() )
			return

		spawnpoint = respawnPoints[ RandomInt( respawnPoints.len() ) ]
	}

	local titan = CreateNPCTitanFromSettings( titanSettings, team, spawnpoint.GetOrigin(), spawnpoint.GetAngles() )
	titan.SetHealth( 2250 )
	titan.SetMaxHealth( 2250 )
	titan.GiveWeapon( titanWeapon )

	titan.GiveOffhandWeapon( "mp_titanability_smoke", TAC_ABILITY_SMOKE )
	titan.SetTacticalAbility( titan.GetOffhandWeapon( TAC_ABILITY_SMOKE ), TTA_SMOKE )

	titan.SetTitle( title )
	titan.SetShortTitle( title )

	titan.SetLookDist( 100000 ) // sees the whole map

	DisableHealthRegen( titan )

	titan.SetSubclass( eSubClass.atdmFreeTitan )

	// a map that announces Titanfalls (Kings Canyon) announces this one, which no player called in
	if ( "titanfallAnnounceFunc" in level )
		level.titanfallAnnounceFunc( null )

	waitthread ScriptedHotDrop( titan, spawnpoint.GetOrigin(), spawnpoint.GetAngles(), "at_hotdrop_drop_2knee_turbo" )

	// the hot drop ends early when the Titan dies in it
	if ( !IsAlive( titan ) )
		return

	thread RespawnCheck( titan, team, title, titanSettings, titanWeapon )

	titan.SetEfficientMode( false )
	titan.SetTouchTriggers( true )

	titan.SetDefaultSchedule( "SCHED_PATROL_PATH" )
}
