// Survival's closing ring on a map that lists its points of interest (Kings Canyon), so the teams are not spread over the
// whole map. It is the R1Delta SDK's world border: the r1d_border_* convars (src/game/shared/worldborder.cpp) and
// fnf_ring_shrink (autorun/sv_r1delta_worldborder.nut), which draw the ring on the clients, close it smoothly and kill a
// player who stays outside it longer than r1d_border_oob_time.
//
// The ring is centered on a random point of interest and is set up as the match leaves the waiting for players
// (SurvivalRing_Setup), sized for the teams in the match then: it starts around the points of interest nearest its center
// that take a team each (startTeams), so few players are not spread over the whole map, and beyond the farthest point of
// interest when there are as many teams as starts. The teams start at those points of interest and the crates are put
// inside the ring. The match waits for its players first (SurvivalRing_DoneWaitingForPlayers), so the ring is not sized for
// the first ones to finish loading the map. After SURVIVAL_RING_DELAY seconds of play the ring closes, reaching
// SURVIVAL_RING_FINAL_RADIUS SURVIVAL_RING_FINAL_TIME seconds before the time limit (at 20 minutes of Kings Canyon's 25): the
// last minutes are played around the point of interest the evac dropship comes to.
//
// The evac dropship comes to the center of the ring (SurvivalRing_SetupEvac), when a single survivor team is left
// (StartSurvival in mp/_gamemode_survival.nut).
//
// The ring has its own wall (SURVIVAL_RING_MATERIAL, materials/r1d/survival_ring_wall.vmt) where the game has the
// r1d_border_material convar; a game without it draws the world border's grid. The clients draw the ring on the minimap
// and the fullscreen map too (client/cl_minimap_ring.nut).
//
// The convars outlive the level. The ring has its own color, and a level that finds that color puts the world border back
// to the SDK's defaults (SurvivalRing_Clear), as Survival does when the match is decided: the ring of a match that was left
// by a map change would kill the players who wait for the next one outside it.

const SURVIVAL_RING_COLOR = "255 120 40"
const SURVIVAL_RING_MATERIAL = "r1d/survival_ring_wall"
const SURVIVAL_RING_DELAY = 90
const SURVIVAL_RING_FINAL_TIME = 300		// seconds of play left at the time limit when the ring reaches SURVIVAL_RING_FINAL_RADIUS
const SURVIVAL_RING_MIN_CLOSE_TIME = 60	// seconds it closes over at least, with a time limit too short for the two above
const SURVIVAL_RING_FINAL_RADIUS = 2500
const SURVIVAL_RING_START_MARGIN = 1000	// beyond the edge of the farthest point of interest it starts around
const SURVIVAL_RING_MIN_START_TEAMS = 3	// team starts the ring has room for at least: two points of interest or more, so two teams start apart
const SURVIVAL_RING_WAIT_TIME = 60		// seconds the match waits for players, from the first one who is in
const SURVIVAL_RING_WAIT_TIME_MAX = 120	// seconds it waits at most, while players it knows of are still loading
const SURVIVAL_RING_OOB_TIME = 10		// seconds outside the ring before the out-of-bounds timer kills
const SURVIVAL_RING_SPAWN_MARGIN = 1000	// a spawn point is used only this far inside the ring (about 12 s of its closing)
const SURVIVAL_RING_SPAWN_FALLBACK = 8	// with none inside, the spawn points nearest the ring's center that are tried
const SURVIVAL_RING_TITAN_DROP_TESTS = 100	// AI nodes inside the ring tried for an AI Titan's drop point
const SURVIVAL_RING_TITAN_DROP_LEAD = 60		// seconds of closing the ring is still away from an AI Titan's drop point at least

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

	level.survivalRingCenter <- null
	level.survivalRingStartRadius <- 0.0
	level.survivalRingStartPOIs <- null	// the points of interest inside the ring as it starts, once SurvivalRing_Setup has run
	level.survivalRingCloseTime <- null	// Time() the ring begins to close, once SurvivalRing_Start has run
	level.survivalRingShrinkSpeed <- 0.0	// units of radius a second while the ring closes
	level.survivalRingWaitStart <- null	// Time() the first player was in
}

// ServerCommand does not exist yet when main() runs
function EntitiesDidLoad()
{
	if ( GetConVarString( "r1d_border_color" ) == SURVIVAL_RING_COLOR )
		SurvivalRing_Clear()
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
	level.survivalRingStartRadius = startRadius
	level.survivalRingStartPOIs = startPOIs

	ServerCommand( "r1d_border_enable 1; r1d_border_shape 1; r1d_border_center_x " + center.x.tointeger() + "; r1d_border_center_y " + center.y.tointeger() +
		"; r1d_border_radius " + startRadius.tointeger() + "; r1d_border_pushback 0; r1d_border_oob_time " + SURVIVAL_RING_OOB_TIME +
		"; r1d_border_color \"" + SURVIVAL_RING_COLOR + "\"; r1d_border_material " + SURVIVAL_RING_MATERIAL )

	printt( "Survival: the ring starts on (" + center.x.tointeger() + ", " + center.y.tointeger() + ") with radius " + startRadius.tointeger() + ", around " + startPOIs.len() + " of " + pois.len() + " points of interest (" + capacity + " team starts) for " + teams + " teams" )
}

// The match begins: the ring closes after SURVIVAL_RING_DELAY seconds
function SurvivalRing_Start()
{
	local startRadius = level.survivalRingStartRadius
	local duration = max( ( GetTimeLimit_ForGameMode() * 60.0 ).tointeger() - SURVIVAL_RING_FINAL_TIME - SURVIVAL_RING_DELAY, SURVIVAL_RING_MIN_CLOSE_TIME )
	ServerCommand( "fnf_ring_shrink " + SURVIVAL_RING_FINAL_RADIUS + " " + duration + " " + SURVIVAL_RING_DELAY )
	level.survivalRingShrinkSpeed = ( startRadius - SURVIVAL_RING_FINAL_RADIUS ) / duration
	level.survivalRingCloseTime = Time() + SURVIVAL_RING_DELAY

	// SurvivalEvacMain runs it before it looks for the evac point
	Evac_SetRoundEndSetupFunc( SurvivalRing_SetupEvac )

	printt( "Survival: the ring closes on (" + level.survivalRingCenter.x.tointeger() + ", " + level.survivalRingCenter.y.tointeger() + ") from radius " + startRadius.tointeger() + " to " + SURVIVAL_RING_FINAL_RADIUS + " over " + duration + " s, after " + SURVIVAL_RING_DELAY + " s" )
}

// The ring's radius now. Until it closes that is the radius it starts with: the convar only has it the frame after
// SurvivalRing_Setup (ServerCommand), and the teams spawn in that frame.
function SurvivalRing_GetRadius()
{
	if ( level.survivalRingCloseTime == null || Time() < level.survivalRingCloseTime )
		return level.survivalRingStartRadius

	return GetConVarFloat( "r1d_border_radius" )
}

// The evac point and the space node at the ring's center. Without a place for the dropship there is no evac.
function SurvivalRing_SetupEvac()
{
	local center = level.survivalRingCenter
	local pos = SurvivalRing_FindEvacPoint( center )
	if ( pos == null )
	{
		printt( "Survival: no room for the evac dropship near the ring's center " + center )
		return
	}

	local toCenter = center - pos
	CreateInfoTarget( pos, Vector( 0, atan2( toCenter.y, toCenter.x ) * 180.0 / PI, 0 ), "survival_ring_evac_node" )
	Evac_AddLocation( "survival_ring_evac_node", pos + Vector( 0, 0, SURVIVAL_RING_SPECTATOR_HEIGHT ), Vector( 80, 0, 0 ) )
	local spaceX = max( -SURVIVAL_RING_SPACE_NODE_MAX_XY, min( SURVIVAL_RING_SPACE_NODE_MAX_XY, pos.x ) )
	local spaceY = max( -SURVIVAL_RING_SPACE_NODE_MAX_XY, min( SURVIVAL_RING_SPACE_NODE_MAX_XY, pos.y ) )
	Evac_SetSpaceNode( CreateInfoTarget( Vector( spaceX, spaceY, SURVIVAL_RING_SPACE_NODE_HEIGHT ), Vector( 0, 0, 0 ), "survival_ring_space_node" ) )

	printt( "Survival: the evac dropship comes to " + pos + ", " + Distance2D( pos, center ).tointeger() + " from the ring's center" )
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

// A drop point for an AI Titan (mp/_gamemode_survival_ai_titan.nut): a random AI node inside the ring as it will be
// SURVIVAL_RING_TITAN_DROP_LEAD seconds later, SURVIVAL_RING_SPAWN_MARGIN from that edge, where a Titan can land as at a
// player's Titanfall (GetTitanReplacementPoint). Null when none of the SURVIVAL_RING_TITAN_DROP_TESTS tried is.
function SurvivalRing_FindTitanDropPoint()
{
	local center = level.survivalRingCenter
	local radius = max( SurvivalRing_GetRadius() - level.survivalRingShrinkSpeed * SURVIVAL_RING_TITAN_DROP_LEAD, SURVIVAL_RING_FINAL_RADIUS )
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

// the SDK's defaults of what SurvivalRing_Setup changes (worldborder.cpp)
function SurvivalRing_Clear()
{
	ServerCommand( "fnf_ring_shrink stop" )
	ServerCommand( "r1d_border_enable -1; r1d_border_shape 0; r1d_border_center_x 0; r1d_border_center_y 0; r1d_border_radius 12000; r1d_border_pushback 1; r1d_border_oob_time 5; r1d_border_color \"0 200 255\"; r1d_border_material r1d/worldborder_grid" )
	level.survivalRingCenter = null
}
