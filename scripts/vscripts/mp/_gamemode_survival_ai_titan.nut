// Survival: the AI Titans of the Spectre team. A match has AI_TITAN_COUNT of them, and with more than six survivor teams
// one for every AI_TITAN_TEAMS_PER_TITAN teams. A third of them drop AI_TITAN_SPAWN_DELAY seconds into the match and the
// others AI_TITAN_SPAWN_DELAY2 seconds later. A destroyed one comes back after AI_TITAN_RESPAWN_DELAY seconds.
// On a map with the closing ring (Kings Canyon, which has no Titan spawn points) they drop inside it, and a drop or a return
// only happens while there are fewer AI Titans than one for every AI_TITAN_TEAMS_PER_TITAN survivor teams still in the match
// (at least one). The ring kills one that stays outside it, as it kills a player.

const AI_TITAN_SPAWN_DELAY = 60
const AI_TITAN_SPAWN_DELAY2 = 300		// counted from AI_TITAN_SPAWN_DELAY: the later Titans drop at 6 minutes
const AI_TITAN_RESPAWN_DELAY = 30
const AI_TITAN_COUNT = 3				// Titanfall Online's: one, then two more
const AI_TITAN_TEAMS_PER_TITAN = 2

// GameStateEnter callback of the Playing state
function SpawnAITitan()
{
	thread SpawnAITitanInternal()
}

function SpawnAITitanInternal()
{
	wait AI_TITAN_SPAWN_DELAY

	// Titanfall Online had three: Major Biggs with an XO-16 now, then Colonel Ralf with a Quad Rocket and Lieutenant Clark
	// with an XO-16. More of them take the same names and weapons in turn. (Its Titan class was titan_stryder_tier0.)
	local titles = [ "#NPC_CUSTOM_ATDM_PILOT_1", "#NPC_CUSTOM_ATDM_PILOT_3", "#NPC_CUSTOM_ATDM_PILOT_4" ]
	local weapons = [ "mp_titanweapon_xo16", "mp_titanweapon_rocket_launcher" ]
	local count = max( AI_TITAN_COUNT, Survival_GetTeamCount() / AI_TITAN_TEAMS_PER_TITAN )
	local firstCount = count / 3
	printt( "Survival: " + count + " AI Titans for " + Survival_GetTeamCount() + " survivor teams, " + firstCount + " of them now" )

	for ( local i = 0; i < count; i++ )
	{
		// a moment apart; the later ones at the second Titan start point of the team, on a map that has them
		if ( i < firstCount )
			delaythread( 1.3 + i * 0.9 ) CallAITitan( TEAM_SPECTRE, titles[ i % titles.len() ], "titan_stryder", weapons[ i % weapons.len() ], false, 0 )
		else
			delaythread( AI_TITAN_SPAWN_DELAY2 + 1.5 + ( i - firstCount ) * 0.9 ) CallAITitan( TEAM_SPECTRE, titles[ i % titles.len() ], "titan_stryder", weapons[ i % weapons.len() ], false, 1 )
	}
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
}

// The ring takes the health of an AI Titan outside it as it takes a player's (SurvivalRing_DamageThink in
// mp/_survival_ring.nut): a Titan the closing ring left behind does not keep its place under the limit. RespawnCheck
// brings it back inside.

// The limit of the AI Titans on a map with the closing ring: fewer living ones than one for every AI_TITAN_TEAMS_PER_TITAN
// survivor teams still in the match (Survival_GetTeamCount), at least one. The Spectre team's players get no Titan, so
// its living Titans are the AI ones.
function Survival_AITitanUnderLimit()
{
	local titans = 0
	foreach ( titan in GetNPCArrayByClass( "npc_titan" ) )
	{
		if ( titan.GetTeam() == TEAM_SPECTRE && IsAlive( titan ) )
			titans++
	}

	return titans < max( 1, Survival_GetTeamCount() / AI_TITAN_TEAMS_PER_TITAN )
}
