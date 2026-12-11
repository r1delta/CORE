// Survival: the AI Titans of the Spectre team. One drops AI_TITAN_SPAWN_DELAY seconds into the match and two more
// AI_TITAN_SPAWN_DELAY2 seconds later. A destroyed one comes back after AI_TITAN_RESPAWN_DELAY seconds.
// On a map with the closing ring (Kings Canyon, which has no Titan spawn points) they drop inside it, and a drop or a return
// only happens while there are fewer AI Titans than one for every two survivor teams still in the match (at least one). The
// ring kills one that stays outside it, as it kills a player.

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
// of the team, a respawn at a random Titan spawn point; on a map with the closing ring, at a point inside the ring.
function CallAITitan( team, title, titanSettings, titanWeapon, isRespawn, spawnpointIdx = 0 )
{
	local origin
	local angles

	if ( level.survivalRingCenter != null )
	{
		if ( !Survival_AITitanUnderLimit() )
			return

		local dropPoint = SurvivalRing_FindTitanDropPoint()
		if ( dropPoint == null )
		{
			printt( "Survival: no drop point inside the ring for an AI Titan" )
			return
		}

		origin = dropPoint.origin
		angles = dropPoint.angles
	}
	else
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

		origin = spawnpoint.GetOrigin()
		angles = spawnpoint.GetAngles()
	}

	local titan = CreateNPCTitanFromSettings( titanSettings, team, origin, angles )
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

	waitthread ScriptedHotDrop( titan, origin, angles, "at_hotdrop_drop_2knee_turbo" )

	// the hot drop ends early when the Titan dies in it
	if ( !IsAlive( titan ) )
		return

	thread RespawnCheck( titan, team, title, titanSettings, titanWeapon )

	titan.SetEfficientMode( false )
	titan.SetTouchTriggers( true )

	titan.SetDefaultSchedule( "SCHED_PATROL_PATH" )

	if ( level.survivalRingCenter != null )
		thread AITitanRingThink( titan )
}

// The ring kills an AI Titan that stays outside it SURVIVAL_RING_OOB_TIME seconds, as it kills a player (r1d_border_oob_time):
// a Titan the closing ring left behind does not keep its place under the limit. RespawnCheck brings it back inside.
function AITitanRingThink( titan )
{
	titan.EndSignal( "OnDeath" )
	titan.EndSignal( "OnDestroy" )

	local outsideSince = null
	for ( ;; )
	{
		wait 1.0

		if ( SurvivalRing_IsInside( titan.GetOrigin() ) )
		{
			outsideSince = null
			continue
		}

		if ( outsideSince == null )
		{
			outsideSince = Time()
		}
		else if ( Time() - outsideSince >= SURVIVAL_RING_OOB_TIME )
		{
			titan.Die( level.worldspawn, level.worldspawn, { scriptType = DF_INSTANT, damageSourceId = eDamageSourceId.outOfBounds } )
			return
		}
	}
}

// The limit of the AI Titans on a map with the closing ring: fewer living ones than one for every two survivor teams still in
// the match, at least one. A team counts while it has a player on it, as the HUD counts it (an eliminated survivor is moved
// to the Spectre team). The Spectre team's players get no Titan, so its living Titans are the AI ones.
function Survival_AITitanUnderLimit()
{
	local teams = {}
	foreach ( player in GetPlayerArray() )
	{
		if ( IsSurvivalTeam( player.GetTeam() ) )
			teams[ player.GetTeam() ] <- true
	}

	local titans = 0
	foreach ( titan in GetNPCArrayByClass( "npc_titan" ) )
	{
		if ( titan.GetTeam() == TEAM_SPECTRE && IsAlive( titan ) )
			titans++
	}

	return titans < max( 1, teams.len() / 2 )
}
