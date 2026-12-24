// Survival's closing ring on a map that lists its points of interest (Kings Canyon), so the teams are not spread over the
// whole map. It is the R1Delta SDK's world border: the r1d_border_* convars (src/game/shared/worldborder.cpp), which draw
// the ring on the clients. The world border's out-of-bounds timer (r1d_border_oob_time) is off: outside the ring a player
// loses health, more in every round, as in Apex Legends (SurvivalRing_DamageThink).
//
// The ring is centered on a random point of interest and is set up as the match leaves the waiting for players
// (SurvivalRing_Setup), sized for the teams in the match then: it starts around the points of interest nearest its center
// that take a team each (startTeams), so few players are not spread over the whole map, and beyond the farthest point of
// interest when there are as many teams as starts. The teams start at those points of interest and the crates are put
// inside the ring. The match waits for its players first (SurvivalRing_DoneWaitingForPlayers), so the ring is not sized for
// the first ones to finish loading the map.
//
// The ring closes in rounds, as Apex Legends' does (SurvivalRing_Think): in each it stands still, then closes to the round's
// circle, which lies somewhere inside the one before it. The circles are chosen with the ring (SurvivalRing_SetupRounds):
// each SURVIVAL_RING_ROUNDS-th root of the way from the radius it starts with to SURVIVAL_RING_FINAL_RADIUS smaller than
// the one before, the last one on a point of interest. The ring is there SURVIVAL_RING_FINAL_TIME seconds before the time
// limit (at 20 minutes of Kings Canyon's 25): the last minutes are played around that point of interest. The clients know the
// round, whether the ring closes, when that changes and the round's circle (level.nv.survivalRing*): they show the countdown
// and the circle on the maps (client/cl_gamemode_survival_ring.nut).
//
// The evac dropship comes to the center of the last circle (SurvivalRing_SetupEvac), when a single survivor team is left
// (StartSurvival in mp/_gamemode_survival.nut).
//
// The ring has its own wall (SURVIVAL_RING_MATERIAL, materials/r1d/survival_ring_wall.vmt) where the game has the
// r1d_border_material convar; a game without it draws the world border's grid. Where the game has the
// r1d_border_glow_width convar, the wall glows where it meets the ground (SURVIVAL_RING_GLOW_WIDTH). The clients draw the
// ring on the minimap and the fullscreen map too (client/cl_minimap_ring.nut).
//
// The convars outlive the level. The ring has its own color, and a level that finds that color puts the world border back
// to the SDK's defaults (SurvivalRing_Clear), as Survival does when the match is decided: the ring of a match that was left
// by a map change would kill the players who wait for the next one outside it. The players of that match still have the
// ring then: the level began without them, and a server does not send them convars that are what it starts with. They are
// sent the defaults as they come in (SurvivalRing_ClientConnected).

const SURVIVAL_RING_COLOR = "255 120 40"
const SURVIVAL_RING_MATERIAL = "r1d/survival_ring_wall"
const SURVIVAL_RING_GLOW_WIDTH = 128		// units behind the wall over which its glow on the ground fades out
const SURVIVAL_RING_ROUNDS = 5
const SURVIVAL_RING_ROUNDS_TIME = 1200.0	// seconds the rounds' times (main) add up to: Kings Canyon's time limit less SURVIVAL_RING_FINAL_TIME
const SURVIVAL_RING_FINAL_TIME = 300		// seconds of play left at the time limit when the ring reaches SURVIVAL_RING_FINAL_RADIUS
const SURVIVAL_RING_MIN_ROUNDS_TIME = 150.0	// seconds the rounds take at least, with a time limit too short for the one above
const SURVIVAL_RING_FINAL_RADIUS = 2500
const SURVIVAL_RING_CENTER_TRIES = 20		// random places tried for a round's circle
const SURVIVAL_RING_MOVE_INTERVAL = 0.1	// seconds between two steps of the closing ring
const SURVIVAL_RING_START_MARGIN = 1000	// beyond the edge of the farthest point of interest it starts around
const SURVIVAL_RING_MIN_START_TEAMS = 3	// team starts the ring has room for at least: two points of interest or more, so two teams start apart
const SURVIVAL_RING_WAIT_TIME = 60		// seconds the match waits for players, from the first one who is in
const SURVIVAL_RING_WAIT_TIME_MAX = 120	// seconds it waits at most, while players it knows of are still loading
const SURVIVAL_RING_DAMAGE_INTERVAL = 1.5	// seconds between two losses of health outside the ring
const SURVIVAL_RING_FINAL_DAMAGE = 0.25	// the share of the full health lost each time once the ring is the last circle
const SURVIVAL_RING_SPAWN_MARGIN = 1000	// a spawn point is used only this far inside the ring
const SURVIVAL_RING_SPAWN_FALLBACK = 8	// with none inside, the spawn points nearest the ring's center that are tried
const SURVIVAL_RING_TITAN_DROP_TESTS = 100	// AI nodes inside the round's circle tried for an AI Titan's drop point

// The evac point: the AI node nearest the ring's center, within SURVIVAL_RING_FINAL_RADIUS, with open sky above a
// dropship-sized hull and room around it
const SURVIVAL_RING_EVAC_HULL_RADIUS = 200
const SURVIVAL_RING_EVAC_HULL_HEIGHT = 200
const SURVIVAL_RING_EVAC_CLEARANCE = 400		// free distance in 16 directions, SURVIVAL_RING_EVAC_CLEARANCE_HEIGHT above the node
const SURVIVAL_RING_EVAC_CLEARANCE_HEIGHT = 128
const SURVIVAL_RING_EVAC_MAX_TESTS = 300
const SURVIVAL_RING_SPACE_NODE_HEIGHT = 30000	// the dropship's space node: high above the evac point, inside the world's coordinates
const SURVIVAL_RING_SPACE_NODE_MAX_XY = 16000	// and this near the map's middle: its flyby animation (ds_space_flyby_dropshipA) reaches over 7000 units out
const SURVIVAL_RING_SPECTATOR_HEIGHT = 1500	// the evac's spectator camera: above the evac point, looking down

function main()
{
	Globalize( SurvivalRing_DoneWaitingForPlayers )
	Globalize( SurvivalRing_Setup )
	Globalize( SurvivalRing_Start )
	Globalize( SurvivalRing_Clear )
	Globalize( SurvivalRing_FilterSpawnpoints )
	// run by SurvivalEvacMain in the scope of mp/_evac.nut, where this file's own functions are not found
	Globalize( SurvivalRing_SetupEvac )
	Globalize( SurvivalRing_FindEvacPoint )
	Globalize( SurvivalRing_CompareDist )
	Globalize( SurvivalRing_FindTitanDropPoint )
	Globalize( SurvivalRing_IsInside )

	RegisterSignal( "SurvivalRing_Stop" )
	AddCallback_OnClientConnected( SurvivalRing_ClientConnected )

	level.survivalRingCenter <- null		// where the ring is now, null without it
	level.survivalRingRadius <- 0.0
	level.survivalRingStartPOIs <- null	// the points of interest inside the ring as it starts, once SurvivalRing_Setup has run
	level.survivalRingRounds <- null		// { center, radius, standTime, closeTime } of each round, once SurvivalRing_Setup has run
	level.survivalRingRound <- 0			// the round that is on, from 1; 0 before the first one and after the last
	level.survivalRingWaitStart <- null	// Time() the first player was in
	level.survivalRingFinalReached <- false	// the ring has closed to the last circle: no more respawn tokens on the ground

	file.resendDefaults <- false			// the level took away the ring of the match before, EntitiesDidLoad

	// Seconds the ring stands still and seconds it closes in each round, of a match with SURVIVAL_RING_ROUNDS_TIME seconds
	// for them: SURVIVAL_RING_ROUNDS of them. Another time limit has them longer or shorter by as much.
	file.roundTimes <- [
		{ standTime = 90, closeTime = 210 },
		{ standTime = 150, closeTime = 135 },
		{ standTime = 135, closeTime = 105 },
		{ standTime = 120, closeTime = 80 },
		{ standTime = 105, closeTime = 70 },
	]

	// The share of its full health a player outside the ring loses every SURVIVAL_RING_DAMAGE_INTERVAL seconds, in each
	// round. They are Apex Legends' (deathfield_damagePercent_0 to _5 of its playlists, every
	// DEATHFIELD_DAMAGE_CHECK_STEP_TIME seconds): from full health a player lasts 51 seconds outside the ring in rounds 1
	// and 2, 15 in round 3, 7.5 in rounds 4 and 5, and 6 once the ring is the last circle.
	file.roundDamage <- [ 0.03, 0.03, 0.10, 0.20, 0.20 ]
}

// ServerCommand does not exist yet when main() runs
function EntitiesDidLoad()
{
	if ( GetConVarString( "r1d_border_color" ) == SURVIVAL_RING_COLOR )
	{
		SurvivalRing_Clear()
		file.resendDefaults = true
	}
}

// A player is in. Until the match has its own ring, he may still have the one the level took away.
function SurvivalRing_ClientConnected( player )
{
	if ( file.resendDefaults && level.survivalRingCenter == null )
		thread SurvivalRing_ResendDefaults()
}

// A convar is sent to the players when it changes: every one the ring sets changes and gets its default again. The world
// border is off in between.
function SurvivalRing_ResendDefaults()
{
	ServerCommand( "r1d_border_enable 0; r1d_border_shape 1; r1d_border_center_x 1; r1d_border_center_y 1; r1d_border_radius 12001; r1d_border_pushback 0; r1d_border_oob_time 0" +
		"; r1d_border_color \"" + SURVIVAL_RING_COLOR + "\"; r1d_border_material " + SURVIVAL_RING_MATERIAL + "; r1d_border_glow_width " + SURVIVAL_RING_GLOW_WIDTH )

	wait 0.1

	if ( level.survivalRingCenter == null )
		SurvivalRing_SetDefaults()
}

// DoneWaitingForPlayers (mp/_gamestate.nut) for Survival with the ring. The match starts SURVIVAL_RING_WAIT_TIME seconds
// after the first player is in, later while players the server knows of are still loading, and SURVIVAL_RING_WAIT_TIME_MAX
// seconds after him at the latest. The players see the countdown (level.nv.connectionTimeout). When everyone has left, the
// wait starts again with the next player.
function SurvivalRing_DoneWaitingForPlayers( connectedPlayersCount )
{
	if ( connectedPlayersCount < 1 )
	{
		if ( level.survivalRingWaitStart != null )
		{
			level.survivalRingWaitStart = null
			level.nv.connectionTimeout = 0
		}
		return false
	}

	local now = Time()
	if ( level.survivalRingWaitStart == null )
	{
		level.survivalRingWaitStart = now
		level.nv.connectionTimeout = now + SURVIVAL_RING_WAIT_TIME
	}

	local waited = now - level.survivalRingWaitStart
	if ( waited < SURVIVAL_RING_WAIT_TIME )
		return false
	if ( waited >= SURVIVAL_RING_WAIT_TIME_MAX )
		return true

	if ( GetConnectingAndConnectedPlayerArray().len() + GetPendingClientsCount() <= connectedPlayersCount )
		return true

	// the countdown goes on to the longest wait
	local timeout = level.survivalRingWaitStart + SURVIVAL_RING_WAIT_TIME_MAX
	if ( level.nv.connectionTimeout != timeout )
		level.nv.connectionTimeout = timeout
	return false
}

// pois: level.pointsOfInterest (mp/spawn.nut), { center, radius, startTeams } each; teams: the survivor teams in the match.
// The ring starts around the points of interest nearest its center, by their far edge, that take the teams between them, and
// SURVIVAL_RING_MIN_START_TEAMS at least: all of them when there are that many teams.
function SurvivalRing_Setup( pois, teams )
{
	local center = Random( pois ).center
	local reach = []
	foreach ( poi in pois )
		reach.append( { poi = poi, dist = Distance2D( center, poi.center ) + poi.radius } )
	reach.sort( SurvivalRing_CompareDist )

	local teamStarts = max( teams, SURVIVAL_RING_MIN_START_TEAMS )
	local startPOIs = []
	local startRadius = 0.0
	local capacity = 0
	foreach ( entry in reach )
	{
		startPOIs.append( entry.poi )
		startRadius = entry.dist
		capacity += entry.poi.startTeams
		if ( capacity >= teamStarts )
			break
	}
	startRadius += SURVIVAL_RING_START_MARGIN

	level.survivalRingCenter = center
	level.survivalRingRadius = startRadius
	level.survivalRingStartPOIs = startPOIs
	SurvivalRing_SetupRounds( startPOIs )

	ServerCommand( "r1d_border_enable 1; r1d_border_shape 1; r1d_border_center_x " + center.x.tointeger() + "; r1d_border_center_y " + center.y.tointeger() +
		"; r1d_border_radius " + startRadius.tointeger() + "; r1d_border_pushback 0; r1d_border_oob_time 0" +
		"; r1d_border_color \"" + SURVIVAL_RING_COLOR + "\"; r1d_border_material " + SURVIVAL_RING_MATERIAL + "; r1d_border_glow_width " + SURVIVAL_RING_GLOW_WIDTH )

	printt( "Survival: the ring starts on (" + center.x.tointeger() + ", " + center.y.tointeger() + ") with radius " + startRadius.tointeger() + ", around " + startPOIs.len() + " of " + pois.len() + " points of interest (" + capacity + " team starts) for " + teams + " teams" )
}

// The circles the ring closes to, round by round (level.survivalRingRounds), from where it is now. Every circle is inside
// the one before it and has the last one inside it. The last one is centered on one of startPOIs, the points of interest
// inside the ring.
function SurvivalRing_SetupRounds( startPOIs )
{
	local center = level.survivalRingCenter
	local radius = level.survivalRingRadius

	local finalCenters = []
	foreach ( poi in startPOIs )
	{
		if ( Distance2D( poi.center, center ) <= radius - SURVIVAL_RING_FINAL_RADIUS )
			finalCenters.append( poi.center )
	}
	local finalCenter = Random( finalCenters )

	local timeScale = max( GetTimeLimit_ForGameMode() * 60.0 - SURVIVAL_RING_FINAL_TIME, SURVIVAL_RING_MIN_ROUNDS_TIME ) / SURVIVAL_RING_ROUNDS_TIME
	local radiusScale = pow( SURVIVAL_RING_FINAL_RADIUS / radius, 1.0 / SURVIVAL_RING_ROUNDS )
	local rounds = []
	local text = ""
	foreach ( index, times in file.roundTimes )
	{
		local last = index == SURVIVAL_RING_ROUNDS - 1
		local roundRadius = last ? SURVIVAL_RING_FINAL_RADIUS.tofloat() : radius * radiusScale
		local roundCenter = last ? finalCenter : SurvivalRing_PickRoundCenter( center, radius, roundRadius, finalCenter )
		rounds.append( { center = roundCenter, radius = roundRadius, standTime = times.standTime * timeScale, closeTime = times.closeTime * timeScale } )
		text += " " + ( index + 1 ) + ": " + roundRadius.tointeger() + " on (" + roundCenter.x.tointeger() + ", " + roundCenter.y.tointeger() + ") " +
			Distance2D( roundCenter, center ).tointeger() + " away, after " + ( times.standTime * timeScale ).tointeger() + " s over " + ( times.closeTime * timeScale ).tointeger() + " s;"

		center = roundCenter
		radius = roundRadius
	}
	level.survivalRingRounds = rounds

	printt( "Survival: the ring's rounds, radius and center:" + text )
}

// A random center for a round's circle of roundRadius: inside the circle before it (center, radius), with the last circle
// around finalCenter inside it. Without luck, the place nearest finalCenter that is.
function SurvivalRing_PickRoundCenter( center, radius, roundRadius, finalCenter )
{
	local reach = radius - roundRadius
	local finalReach = roundRadius - SURVIVAL_RING_FINAL_RADIUS
	for ( local i = 0; i < SURVIVAL_RING_CENTER_TRIES; i++ )
	{
		local angle = RandomFloat( 0, 2.0 * PI )
		local dist = reach * sqrt( RandomFloat( 0, 1 ) )
		local pos = Vector( center.x + cos( angle ) * dist, center.y + sin( angle ) * dist, center.z )
		if ( Distance2D( pos, finalCenter ) <= finalReach )
			return pos
	}

	local dist = Distance2D( center, finalCenter )
	if ( dist <= reach )
		return finalCenter

	return center + ( finalCenter - center ) * ( reach / dist )
}

// The match begins: the ring's rounds
function SurvivalRing_Start()
{
	thread SurvivalRing_Think()
	thread SurvivalRing_DamageThink()

	// SurvivalEvacMain runs it before it looks for the evac point
	Evac_SetRoundEndSetupFunc( SurvivalRing_SetupEvac )
}

// The rounds, until the ring is the last circle or is taken away (SurvivalRing_Clear)
function SurvivalRing_Think()
{
	level.ent.EndSignal( "SurvivalRing_Stop" )

	OnThreadEnd(
		function() : ()
		{
			level.survivalRingRound = 0
			level.nv.survivalRingRound = 0
			level.nv.survivalRingClosing = false
			level.nv.survivalRingRoundRadius = 0.0
		}
	)

	foreach ( index, round in level.survivalRingRounds )
	{
		level.survivalRingRound = index + 1
		level.nv.survivalRingRoundX = round.center.x
		level.nv.survivalRingRoundY = round.center.y
		level.nv.survivalRingRoundRadius = round.radius
		level.nv.survivalRingClosing = false
		level.nv.survivalRingChangeTime = Time() + round.standTime
		level.nv.survivalRingRound = index + 1
		printt( "Survival: ring round " + ( index + 1 ) + ", the ring closes in " + round.standTime.tointeger() + " s" )

		wait round.standTime

		local fromCenter = level.survivalRingCenter
		local fromRadius = level.survivalRingRadius
		local startTime = Time()
		level.nv.survivalRingChangeTime = startTime + round.closeTime
		level.nv.survivalRingClosing = true
		printt( "Survival: ring round " + ( index + 1 ) + ", the ring closes from radius " + fromRadius.tointeger() + " to " + round.radius.tointeger() + " over " + round.closeTime.tointeger() + " s" )

		for ( ;; )
		{
			local frac = min( ( Time() - startTime ) / round.closeTime, 1.0 )
			SurvivalRing_Move( fromCenter + ( round.center - fromCenter ) * frac, fromRadius + ( round.radius - fromRadius ) * frac )
			if ( frac >= 1.0 )
				break

			wait SURVIVAL_RING_MOVE_INTERVAL
		}
	}

	level.survivalRingFinalReached = true
	printt( "Survival: the ring is the last circle, no more respawn tokens" )
}

// The ring's damage, until the ring is taken away (SurvivalRing_Clear): every SURVIVAL_RING_DAMAGE_INTERVAL seconds each
// living player, Titan and AI Spectre outside the ring loses the round's share of its full health. Whatever its health, it
// lasts as long there as a player of Apex Legends does.
function SurvivalRing_DamageThink()
{
	level.ent.EndSignal( "SurvivalRing_Stop" )

	for ( ;; )
	{
		wait SURVIVAL_RING_DAMAGE_INTERVAL

		local round = level.survivalRingRound
		local share = round >= 1 ? file.roundDamage[ round - 1 ] : SURVIVAL_RING_FINAL_DAMAGE

		foreach ( player in GetPlayerArray() )
		{
			if ( IsAlive( player ) && !player.IsNoclipping() )
				SurvivalRing_Damage( player, share )
		}

		// the Titans without a Pilot in them: the AI Titans, and the players' own
		foreach ( titan in GetNPCArrayByClass( "npc_titan" ) )
		{
			if ( IsAlive( titan ) )
				SurvivalRing_Damage( titan, share )
		}

		// the Spectre team's AI Spectres, so none of them is left fighting outside the ring
		foreach ( spectre in GetNPCArrayByClass( "npc_spectre" ) )
		{
			if ( IsAlive( spectre ) )
				SurvivalRing_Damage( spectre, share )
		}
	}
}

// Health is lost in whole points: what is left of the share is kept for the next time (ent.s.survivalRingDamageLeft)
function SurvivalRing_Damage( ent, share )
{
	if ( !( "survivalRingDamageLeft" in ent.s ) )
		ent.s.survivalRingDamageLeft <- 0.0

	if ( SurvivalRing_IsInside( ent.GetOrigin() ) )
	{
		ent.s.survivalRingDamageLeft = 0.0
		return
	}

	local damage = ent.GetMaxHealth() * share + ent.s.survivalRingDamageLeft
	local points = ( damage + 0.001 ).tointeger()
	ent.s.survivalRingDamageLeft = damage - points
	if ( points < 1 )
		return

	// a Titan's shield does not keep the ring off its hull
	if ( ent.IsTitan() )
	{
		local soul = ent.GetTitanSoul()
		if ( IsValid( soul ) )
			soul.SetShieldHealth( 0 )
	}

	ent.TakeDamage( points, level.worldspawn, level.worldspawn, { origin = ent.GetOrigin(), scriptType = DF_NO_INDICATOR | DF_STOPS_TITAN_REGEN, damageSourceId = eDamageSourceId.outOfBounds } )
}

function SurvivalRing_Move( center, radius )
{
	level.survivalRingCenter = center
	level.survivalRingRadius = radius
	ServerCommand( "r1d_border_radius " + format( "%.1f", radius ) + "; r1d_border_center_x " + format( "%.1f", center.x ) + "; r1d_border_center_y " + format( "%.1f", center.y ) )
}

// The ring's radius now: the convar only has it the frame after ServerCommand, and the teams spawn in the frame of
// SurvivalRing_Setup
function SurvivalRing_GetRadius()
{
	return level.survivalRingRadius
}

// The evac point and the space node at the center of the ring's last circle. Without a place for the dropship there is no evac.
function SurvivalRing_SetupEvac()
{
	local rounds = level.survivalRingRounds
	local center = rounds[ rounds.len() - 1 ].center
	local pos = SurvivalRing_FindEvacPoint( center )
	if ( pos == null )
	{
		printt( "Survival: no room for the evac dropship near the center of the ring's last circle " + center )
		return
	}

	local toCenter = center - pos
	CreateInfoTarget( pos, Vector( 0, atan2( toCenter.y, toCenter.x ) * 180.0 / PI, 0 ), "survival_ring_evac_node" )
	Evac_AddLocation( "survival_ring_evac_node", pos + Vector( 0, 0, SURVIVAL_RING_SPECTATOR_HEIGHT ), Vector( 80, 0, 0 ) )
	local spaceX = max( -SURVIVAL_RING_SPACE_NODE_MAX_XY, min( SURVIVAL_RING_SPACE_NODE_MAX_XY, pos.x ) )
	local spaceY = max( -SURVIVAL_RING_SPACE_NODE_MAX_XY, min( SURVIVAL_RING_SPACE_NODE_MAX_XY, pos.y ) )
	Evac_SetSpaceNode( CreateInfoTarget( Vector( spaceX, spaceY, SURVIVAL_RING_SPACE_NODE_HEIGHT ), Vector( 0, 0, 0 ), "survival_ring_space_node" ) )

	printt( "Survival: the evac dropship comes to " + pos + ", " + Distance2D( pos, center ).tointeger() + " from the center of the ring's last circle" )
}

// Brush-only traces: the survivors, AI and Titans gathered at the ring's center by the epilogue do not block the dropship's place
function SurvivalRing_FindEvacPoint( center )
{
	local candidates = []
	local nodeCount = GetNodeCount()
	for ( local node = 0; node < nodeCount; node++ )
	{
		local pos = GetNodePos( node, HULL_HUMAN )
		local dist = Distance2D( pos, center )
		if ( dist <= SURVIVAL_RING_FINAL_RADIUS )
			candidates.append( { pos = pos, dist = dist } )
	}
	candidates.sort( SurvivalRing_CompareDist )

	local hullMins = Vector( -SURVIVAL_RING_EVAC_HULL_RADIUS, -SURVIVAL_RING_EVAC_HULL_RADIUS, 0 )
	local hullMaxs = Vector( SURVIVAL_RING_EVAC_HULL_RADIUS, SURVIVAL_RING_EVAC_HULL_RADIUS, SURVIVAL_RING_EVAC_HULL_HEIGHT )
	foreach ( index, candidate in candidates )
	{
		if ( index >= SURVIVAL_RING_EVAC_MAX_TESTS )
			break

		local pos = candidate.pos
		local start = pos + Vector( 0, 0, 16 )
		local sky = TraceHull( start, Vector( start.x, start.y, SURVIVAL_RING_SPACE_NODE_HEIGHT ), hullMins, hullMaxs, null, TRACE_MASK_SOLID_BRUSHONLY, TRACE_COLLISION_GROUP_NONE )
		if ( sky.startSolid || ( sky.fraction < 1.0 && !sky.hitSky ) )
			continue

		local clear = true
		local side = pos + Vector( 0, 0, SURVIVAL_RING_EVAC_CLEARANCE_HEIGHT )
		for ( local i = 0; i < 16 && clear; i++ )
		{
			local yaw = i * 22.5 * PI / 180.0
			if ( TraceLine( side, side + Vector( cos( yaw ), sin( yaw ), 0 ) * SURVIVAL_RING_EVAC_CLEARANCE, null, TRACE_MASK_SOLID_BRUSHONLY, TRACE_COLLISION_GROUP_NONE ).fraction < 1.0 )
				clear = false
		}
		if ( clear )
			return pos
	}

	return null
}

function SurvivalRing_CompareDist( a, b )
{
	if ( a.dist > b.dist )
		return 1
	if ( a.dist < b.dist )
		return -1
	return 0
}

// FindSpawnPoint (mp/spawn.nut): the spawn points inside the ring, SURVIVAL_RING_SPAWN_MARGIN from its edge, in their rated
// order; with none, the SURVIVAL_RING_SPAWN_FALLBACK nearest its center. Without the ring, all of them.
function SurvivalRing_FilterSpawnpoints( spawnpoints )
{
	if ( level.survivalRingCenter == null )
		return spawnpoints

	local center = level.survivalRingCenter
	local maxDist = SurvivalRing_GetRadius() - SURVIVAL_RING_SPAWN_MARGIN
	local inside = []
	foreach ( spawnpoint in spawnpoints )
	{
		if ( Distance2D( spawnpoint.GetOrigin(), center ) <= maxDist )
			inside.append( spawnpoint )
	}
	if ( inside.len() )
		return inside

	local nearest = ArrayClosest( spawnpoints, center )
	if ( nearest.len() > SURVIVAL_RING_SPAWN_FALLBACK )
		nearest.resize( SURVIVAL_RING_SPAWN_FALLBACK )
	return nearest
}

// A drop point for an AI Titan (mp/_gamemode_survival_ai_titan.nut): a random AI node inside the round's circle, which the
// ring closes to next (the ring itself outside the rounds), SURVIVAL_RING_SPAWN_MARGIN from its edge, where a Titan can
// land as at a player's Titanfall (GetTitanReplacementPoint). Null when none of the SURVIVAL_RING_TITAN_DROP_TESTS tried is.
function SurvivalRing_FindTitanDropPoint()
{
	local center = level.survivalRingCenter
	local radius = level.survivalRingRadius
	if ( level.survivalRingRound > 0 )
	{
		local round = level.survivalRingRounds[ level.survivalRingRound - 1 ]
		center = round.center
		radius = round.radius
	}
	local maxDist = radius - SURVIVAL_RING_SPAWN_MARGIN
	local candidates = []
	local nodeCount = GetNodeCount()
	for ( local node = 0; node < nodeCount; node++ )
	{
		local pos = GetNodePos( node, HULL_HUMAN )
		if ( Distance2D( pos, center ) <= maxDist )
			candidates.append( pos )
	}
	ArrayRandomize( candidates )

	local analysis = GetAnalysisForModel( ATLAS_MODEL, HOTDROP_TURBO_ANIM )
	foreach ( index, pos in candidates )
	{
		if ( index >= SURVIVAL_RING_TITAN_DROP_TESTS )
			break

		local dropPoint = TitanHulldropSpawnpoint( analysis, pos )
		if ( dropPoint == null || NearTitanfallBlocker( dropPoint ) || !EdgeTraceDropPoint( dropPoint ) || !TitanTestDropPoint( dropPoint, analysis ) )
			continue

		return { origin = dropPoint, angles = Vector( 0, RandomFloat( 0, 360 ), 0 ) }
	}

	return null
}

// Whether a position is inside the ring, margin from its edge; everywhere without it
function SurvivalRing_IsInside( origin, margin = 0 )
{
	if ( level.survivalRingCenter == null )
		return true

	return Distance2D( origin, level.survivalRingCenter ) <= SurvivalRing_GetRadius() - margin
}

// Stops the rounds and takes the ring away
function SurvivalRing_Clear()
{
	level.ent.Signal( "SurvivalRing_Stop" )
	SurvivalRing_SetDefaults()
	level.survivalRingCenter = null
}

// the SDK's defaults of what SurvivalRing_Setup changes (worldborder.cpp)
function SurvivalRing_SetDefaults()
{
	ServerCommand( "r1d_border_enable -1; r1d_border_shape 0; r1d_border_center_x 0; r1d_border_center_y 0; r1d_border_radius 12000; r1d_border_pushback 1; r1d_border_oob_time 5; r1d_border_color \"0 200 255\"; r1d_border_material r1d/worldborder_grid; r1d_border_glow_width 0" )
}
