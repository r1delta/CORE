
const SPAWNPOINT_USE_COOLDOWN = 1.0

// Points of interest, set up by SetupPointsOfInterest() on the maps converted from Apex Legends (Kings Canyon):
// - a map script lists them in level.mapPointsOfInterest, an array of { center, radius } (mp/mp_rr_canyonlands_64k_x_64k:
//   Apex's hot zones); without a list a point of interest is a group of pilot spawn points
// - a listed point of interest with fewer than POI_MIN_PILOT_SPAWNS pilot spawn points gets POI_GENERATED_PILOT_SPAWNS for
//   each team Survival starts there first (startTeams)
// - a map without drop pod spawn points gets DROPPOD_FALLBACK_PER_POI in each point of interest: SpawnFrontlineSquad skips
//   a squad that has no drop pod spawn point, so no mode spawned AI on these maps. Survival drops its Spectres at the
//   points of interest a survivor is in (GetPopulatedPOIDropPodSpawnPoint).
// Generated spawn points stand on AI nodes, inside the map (no trigger_out_of_bounds or trigger_hurt), closest to the
// center of their point of interest first.
const POI_SPAWN_GROUP_LINK = 1500 // pilot spawn points this close to each other (2D) are one point of interest
const POI_SPAWN_GROUP_RADIUS = 2048 // the radius (2D) of a point of interest that is a group of pilot spawn points
const POI_HEIGHT_RANGE = 512 // how far below or above the pilot spawn points a generated spawn point may stand
const POI_NODE_GRID_CELL = 2048
const POI_MAX_TESTS = 300 // candidates tested per point of interest and kind of spawn point at most
const POI_MIN_PILOT_SPAWNS = 4
const POI_GENERATED_PILOT_SPAWNS = 12 // per Survival team the point of interest takes first (startTeams)
const POI_PILOT_SPAWN_SPACING = 384 // minimum distance (2D) from the other pilot spawn points of the point of interest
const DROPPOD_FALLBACK_PER_POI = 3
const MAP_REMOVED_SPAWNPOINT_MATCH_DIST = 16 // a spawn point this close to an origin of level.mapRemovedSpawnpoints is removed
const DROPPOD_FALLBACK_SPACING = 384 // minimum distance (2D) between two drop pod spawn points of one point of interest
const DROPPOD_FALLBACK_SKY_TRACE = 30000 // how far up the open-sky trace goes
const DROPPOD_FALLBACK_POD_RADIUS = 32 // half width of the hull traced up to the sky
const DROPPOD_FALLBACK_POD_HEIGHT = 72
const DROPPOD_FALLBACK_WALL_CLEARANCE = 96 // free distance around the point in 8 directions: the pod and the squad leaving it
const DROPPOD_FALLBACK_WALL_TRACE_HEIGHT = 48 // the wall traces start this far above the floor, over curbs and small slopes

function main()
{
	level.spawnData <- []
	level.postDropData <- []
	level.viewPointData <- {}
	level.spawnpointVisibilityCheck <- true
	level.allSpawnpoints <- []
	level.pointsOfInterest <- null // the points of interest a map lists, once SetupPointsOfInterest() has set them up

	Globalize( IsSpawnpointValid )
	Globalize( IsReservedSpawnpointValid )
	Globalize( IsSpawnpointValidDrop )
	Globalize( CreateNoSpawnArea )
	Globalize( DeleteNoSpawnArea )
	Globalize( IsSpawnpointInNoSpawnArea )
	Globalize( InitSpawnpointNearbyHardpoints )
	Globalize( Spawning_HardpointChangedTeams )
	Globalize( SpawnpointShowHardpoints )

	// spawn debug
	Globalize( RecordSpawnData )
	Globalize( StoreSpawnData )
	Globalize( ResetSpawnData )
	Globalize( PostDropSpawnData )

	if ( IsHighPerfDevServer() )
	{
		Globalize( DumpSpawnData )
		Globalize( DumpLastSpawndata )

	    Globalize( RecalculateSpawnData )
	    Globalize( RecalculateSpawnDataComplete )
	    Globalize( RestoreSpawnData )
	    Globalize( SetSpawnDataIndex )
	    Globalize( CullSpawnData )
	    Globalize( CullTitanPlayerData )
	    Globalize( CullSpawnDataPlayers )
	    Globalize( CullNoPetData )
	    Globalize( CullSpawnDataKeepPlayer )
	    Globalize( DeepClone )
	    Globalize( SpawnDataIsSpawnpointInvalid )
	}

	//Globalize( RateSpawnpoint )

	Globalize( SwapSpawnpointTeams )

	Globalize( DebugCycleSpawns )

	Globalize( SpawnRandomTitan )

	Globalize( FilterSpawnpointsByTeam )
	Globalize( FindSpawnPoint )
	Globalize( FindStartSpawnPoint )
	Globalize( FindClosestSpawnPoint )
	//Globalize( CodeCallback_SpawnpointDebugText )
	Globalize( GameModeRemove )

	Globalize( RateFrontLinePlayerSpawnpoint )
	Globalize( RateSpawnpoint_Generic )

	FlagInit( "DisplaySpawnData" )
	thread DisplaySpawnData()

	level._titan_starts <- []
	AddSpawnCallback( "info_spawnpoint_titan_start", OnTitanStartSpawn )
	AddSpawnCallback( "info_intermission", OnInfoIntermissionSpawn )

	AddSpawnCallback( "info_player_teamspawn", InitSpawnpoints )
	AddSpawnCallback( "info_player_start", InitSpawnpoints )
	AddSpawnCallback( "info_spawnpoint_droppod", InitSpawnpoints )
	AddSpawnCallback( "info_spawnpoint_titan", InitSpawnpoints )
	AddSpawnCallback( "info_spawnpoint_human", InitSpawnpoints )
	AddSpawnCallback( "info_spawnpoint_dropship_start", InitSpawnpoints )
	AddSpawnCallback( "info_spawnpoint_droppod_start", InitSpawnpoints )
	AddSpawnCallback( "info_spawnpoint_titan_start", InitSpawnpoints )
	AddSpawnCallback( "info_spawnpoint_human_start", InitSpawnpoints )
	AddSpawnCallback( "info_spawnpoint_dropship", InitSpawnpoints )
	AddSpawnCallback( "info_replacement_titan_spawn", InitSpawnpoints )
	AddSpawnCallback( "info_spawnpoint_marvin", InitSpawnpoints )
	AddSpawnCallback( "info_spawnpoint_flag", InitSpawnpoints )

	level.spawnRatingFunc_Pilot <- Bind( RateSpawnpoint_Generic )
	level.spawnRatingFunc_Generic <- Bind( RateSpawnpoint_Generic )
	file.cycleSpawns <- false
	file.noSpawnArea <- {}

	local friendlyAIValue = 1.75
	if ( GameModeHasCapturePoints() )
		friendlyAIValue = 0.75
	file.spawnRatingFriendlyAIValue <- friendlyAIValue

	SpawnPoints_SetRatingMultipliers_Enemy( TD_TITAN, -10.0, -6.0, -1.0 )
	SpawnPoints_SetRatingMultipliers_Friendly( TD_TITAN, 0.25, 1.75, friendlyAIValue )

	SpawnPoints_SetRatingMultipliers_Enemy( TD_WALLRUN, -10.0, -6.0, -1.0 )
	SpawnPoints_SetRatingMultipliers_Friendly( TD_WALLRUN, 0.25, 1.75, friendlyAIValue )
}

function EntitiesDidLoad()
{
	InitSpawnsVisibleToTurret()
	InitSpawnsVisibleToBBTurret()
	InitSpawnpointsFloorIsLava()
	thread SetupPointsOfInterest()
}

function SetupPointsOfInterest()
{
	WaitEndFrame() // map scripts create their own drop pod spawn points in their EntitiesDidLoad (mp_nest2, mp_mia)

	local needDropPods = !GetEntArrayByClass_Expensive( "info_spawnpoint_droppod" ).len() && !GetEntArrayByClass_Expensive( "info_spawnpoint_droppod_start" ).len()
	local hasMapList = "mapPointsOfInterest" in level
	if ( !needDropPods && !hasMapList )
		return

	local spawnOrigins = []
	foreach ( spawnpoint in GetEntArrayByClass_Expensive( "info_spawnpoint_human" ) )
		spawnOrigins.append( spawnpoint.GetOrigin() )

	local nodeGrid = {}
	local nodeCount = GetNodeCount()
	for ( local node = 0; node < nodeCount; node++ )
	{
		local pos = GetNodePos( node, HULL_HUMAN )
		local key = POI_GridKey( floor( pos.x / POI_NODE_GRID_CELL ), floor( pos.y / POI_NODE_GRID_CELL ) )
		if ( !( key in nodeGrid ) )
			nodeGrid[ key ] <- []
		nodeGrid[ key ].append( pos )
	}

	local blockers = GetEntArrayByClass_Expensive( "trigger_out_of_bounds" )
	blockers.extend( GetEntArrayByClass_Expensive( "trigger_hurt" ) )

	local pois = hasMapList ? POI_FromMapList( level.mapPointsOfInterest, spawnOrigins ) : POI_FromSpawnGroups( spawnOrigins )
	local pilotSpawnsCreated = 0
	local dropPodsCreated = 0
	local poisWithoutDropPods = 0

	foreach ( poi in pois )
	{
		local candidates = POI_GetCandidates( poi, nodeGrid )
		// where the AI of the point of interest goes (GetDropPodSpawnPointPOI): the AI node or pilot spawn point nearest its
		// center. A listed center has no height, and no node is near it on Kings Canyon.
		poi.goal <- candidates.len() ? candidates[0].pos : poi.center

		if ( hasMapList && poi.spawnOrigins.len() < POI_MIN_PILOT_SPAWNS )
			pilotSpawnsCreated += POI_CreatePilotSpawnpoints( poi, candidates, blockers, pilotSpawnsCreated )

		if ( needDropPods )
		{
			local created = POI_CreateDropPodSpawnpoints( poi, candidates, blockers, dropPodsCreated )
			dropPodsCreated += created
			if ( created < DROPPOD_FALLBACK_PER_POI )
				poisWithoutDropPods++
		}
	}

	if ( hasMapList )
		level.pointsOfInterest = pois

	printt( GetMapName() + ": " + pois.len() + " points of interest (" + ( hasMapList ? "listed by the map" : "groups of pilot spawn points" ) + "); created " + pilotSpawnsCreated + " pilot spawn points and " + dropPodsCreated + " drop pod spawn points (" + poisWithoutDropPods + " points of interest with fewer than " + DROPPOD_FALLBACK_PER_POI + "); " + spawnOrigins.len() + " pilot spawn points and " + nodeCount + " AI nodes on the map" )
}

function POI_GridKey( cellX, cellY )
{
	return cellX.tointeger() + "_" + cellY.tointeger()
}

// { center, radius, spawnOrigins (the pilot spawn points in it), minZ, maxZ (the heights a generated spawn point may have) }
function POI_Create( center, radius, spawnOrigins, heightOrigins )
{
	local minZ = heightOrigins.len() ? heightOrigins[0].z : center.z
	local maxZ = minZ
	foreach ( origin in heightOrigins )
	{
		minZ = min( minZ, origin.z )
		maxZ = max( maxZ, origin.z )
	}
	return { center = center, radius = radius, spawnOrigins = spawnOrigins, minZ = minZ - POI_HEIGHT_RANGE, maxZ = maxZ + POI_HEIGHT_RANGE }
}

// the heights come from the pilot spawn points in the point of interest, or from all of the map's when it has none
function POI_FromMapList( mapList, spawnOrigins )
{
	local pois = []
	foreach ( entry in mapList )
	{
		local inside = []
		foreach ( origin in spawnOrigins )
		{
			if ( Distance2D( origin, entry.center ) <= entry.radius )
				inside.append( origin )
		}
		local poi = POI_Create( entry.center, entry.radius, inside, inside.len() ? inside : spawnOrigins )
		poi.startTeams <- "startTeams" in entry ? entry.startTeams : 1 // Survival_FindStartSpawnPoint
		pois.append( poi )
	}
	return pois
}

// single-link groups: two pilot spawn points closer than POI_SPAWN_GROUP_LINK are in the same point of interest
function POI_FromSpawnGroups( origins )
{
	local roots = []
	for ( local i = 0; i < origins.len(); i++ )
		roots.append( i )

	local linkSqr = POI_SPAWN_GROUP_LINK * POI_SPAWN_GROUP_LINK
	for ( local i = 0; i < origins.len(); i++ )
	{
		for ( local j = i + 1; j < origins.len(); j++ )
		{
			local dx = origins[i].x - origins[j].x
			local dy = origins[i].y - origins[j].y
			if ( dx * dx + dy * dy <= linkSqr )
				roots[ POI_FindRoot( roots, i ) ] = POI_FindRoot( roots, j )
		}
	}

	local groups = {}
	for ( local i = 0; i < origins.len(); i++ )
	{
		local root = POI_FindRoot( roots, i )
		if ( !( root in groups ) )
			groups[ root ] <- []
		groups[ root ].append( origins[i] )
	}

	local pois = []
	foreach ( members in groups )
	{
		local center = Vector( 0, 0, 0 )
		foreach ( origin in members )
			center += origin
		pois.append( POI_Create( center * ( 1.0 / members.len() ), POI_SPAWN_GROUP_RADIUS, members, members ) )
	}
	return pois
}

function POI_FindRoot( roots, i )
{
	while ( roots[i] != i )
	{
		roots[i] = roots[ roots[i] ]
		i = roots[i]
	}
	return i
}

// the AI nodes and pilot spawn points in the point of interest and its height range, closest to the center first
function POI_GetCandidates( poi, nodeGrid )
{
	local positions = clone poi.spawnOrigins
	local cellRange = ceil( poi.radius / POI_NODE_GRID_CELL ).tointeger()
	local cellX = floor( poi.center.x / POI_NODE_GRID_CELL ).tointeger()
	local cellY = floor( poi.center.y / POI_NODE_GRID_CELL ).tointeger()
	for ( local x = cellX - cellRange; x <= cellX + cellRange; x++ )
	{
		for ( local y = cellY - cellRange; y <= cellY + cellRange; y++ )
		{
			local key = POI_GridKey( x, y )
			if ( key in nodeGrid )
				positions.extend( nodeGrid[ key ] )
		}
	}

	local candidates = []
	foreach ( pos in positions )
	{
		if ( pos.z < poi.minZ || pos.z > poi.maxZ )
			continue
		local dist = Distance2D( pos, poi.center )
		if ( dist <= poi.radius )
			candidates.append( { pos = pos, dist = dist } )
	}
	candidates.sort( POI_CompareDist )
	return candidates
}

function POI_CompareDist( a, b )
{
	if ( a.dist > b.dist )
		return 1
	if ( a.dist < b.dist )
		return -1
	return 0
}

function POI_IsSpaced( pos, origins, spacing )
{
	foreach ( origin in origins )
	{
		if ( Distance2D( pos, origin ) < spacing )
			return false
	}
	return true
}

function POI_IsInBlocker( pos, blockers )
{
	foreach ( blocker in blockers )
	{
		if ( blocker.ContainsPoint( pos ) )
			return true
	}
	return false
}

function POI_YawToCenter( poi, pos )
{
	local toCenter = poi.center - pos
	return Vector( 0, atan2( toCenter.y, toCenter.x ) * 180.0 / PI, 0 )
}

// up to POI_GENERATED_PILOT_SPAWNS per start team pilot spawn points where a pilot fits, POI_PILOT_SPAWN_SPACING from the others
function POI_CreatePilotSpawnpoints( poi, candidates, blockers, nameIndex )
{
	local created = 0
	local tests = 0
	foreach ( candidate in candidates )
	{
		if ( created >= POI_GENERATED_PILOT_SPAWNS * poi.startTeams || tests >= POI_MAX_TESTS )
			break

		local pos = candidate.pos
		if ( !POI_IsSpaced( pos, poi.spawnOrigins, POI_PILOT_SPAWN_SPACING ) )
			continue

		tests++
		if ( POI_IsInBlocker( pos, blockers ) )
			continue
		if ( TraceHull( pos + Vector( 0, 0, 8 ), pos + Vector( 0, 0, 9 ), Vector( -16, -16, 0 ), Vector( 16, 16, 72 ), null, TRACE_MASK_PLAYERSOLID, TRACE_COLLISION_GROUP_PLAYER ).startSolid )
			continue

		local spawnpoint = CreateEntity( "info_spawnpoint_human" )
		spawnpoint.SetName( "poi_spawnpoint_human_" + ( nameIndex + created ) )
		spawnpoint.SetOrigin( pos )
		spawnpoint.SetAngles( POI_YawToCenter( poi, pos ) )
		spawnpoint.SetTeam( TEAM_UNASSIGNED )
		DispatchSpawn( spawnpoint )
		if ( !IsValid( spawnpoint ) )
			continue

		poi.spawnOrigins.append( pos )
		created++
	}
	return created
}

// up to DROPPOD_FALLBACK_PER_POI drop pod spawn points that pass POI_IsDropPodClear
function POI_CreateDropPodSpawnpoints( poi, candidates, blockers, nameIndex )
{
	local origins = []
	local tests = 0
	foreach ( candidate in candidates )
	{
		if ( origins.len() >= DROPPOD_FALLBACK_PER_POI || tests >= POI_MAX_TESTS )
			break

		local pos = candidate.pos
		if ( !POI_IsSpaced( pos, origins, DROPPOD_FALLBACK_SPACING ) )
			continue

		tests++
		if ( !POI_IsDropPodClear( pos, blockers ) )
			continue

		// not CreateDropPodSpawnPoint(): mp_box_towerdefense replaces it with a three-parameter version
		local dropPodSpawn = CreateEntity( "info_spawnpoint_droppod" )
		dropPodSpawn.SetName( "fallback_droppod_" + ( nameIndex + origins.len() ) )
		dropPodSpawn.SetOrigin( pos )
		dropPodSpawn.SetAngles( POI_YawToCenter( poi, pos ) )
		dropPodSpawn.SetTeam( TEAM_UNASSIGNED )
		DispatchSpawn( dropPodSpawn )
		// the engine removes a drop pod spawn point from a spot it rejects (Titan spawn points too, pilot spawn points
		// not): about half of the spots that pass POI_IsDropPodClear on Kings Canyon
		if ( !IsValid( dropPodSpawn ) )
			continue

		// GetPopulatedPOIDropPodSpawnPoint: Survival drops Spectres at points of interest with survivors in them
		dropPodSpawn.s.poiCenter <- poi.center
		dropPodSpawn.s.poiRadius <- poi.radius
		dropPodSpawn.s.poiGoal <- poi.goal
		origins.append( pos )
	}
	return origins.len()
}

// open sky above a pod-sized hull, DROPPOD_FALLBACK_WALL_CLEARANCE free in 8 directions, not out of bounds or in a hurt trigger
function POI_IsDropPodClear( pos, blockers )
{
	local podMins = Vector( -DROPPOD_FALLBACK_POD_RADIUS, -DROPPOD_FALLBACK_POD_RADIUS, 0 )
	local podMaxs = Vector( DROPPOD_FALLBACK_POD_RADIUS, DROPPOD_FALLBACK_POD_RADIUS, DROPPOD_FALLBACK_POD_HEIGHT )
	local skyStart = pos + Vector( 0, 0, 16 )
	local skyResult = TraceHull( skyStart, skyStart + Vector( 0, 0, DROPPOD_FALLBACK_SKY_TRACE ), podMins, podMaxs, null, TRACE_MASK_SOLID, TRACE_COLLISION_GROUP_NONE )
	if ( skyResult.startSolid || ( skyResult.fraction < 1.0 && !skyResult.hitSky ) )
		return false

	local wallStart = pos + Vector( 0, 0, DROPPOD_FALLBACK_WALL_TRACE_HEIGHT )
	for ( local i = 0; i < 8; i++ )
	{
		local yaw = i * 45.0 * PI / 180.0
		local wallEnd = wallStart + Vector( cos( yaw ), sin( yaw ), 0 ) * DROPPOD_FALLBACK_WALL_CLEARANCE
		if ( TraceLine( wallStart, wallEnd, null, TRACE_MASK_SOLID, TRACE_COLLISION_GROUP_NONE ).fraction < 1.0 )
			return false
	}

	return !POI_IsInBlocker( pos, blockers )
}


function InitSpawnpointsFloorIsLava()
{
	if ( !Riff_FloorIsLava() )
		return

	local visibleFogTop = GetVisibleFogTop()
	local maxTitanSpawnFogHeight = GetMaxTitanSpawnFogHeight()

	foreach ( spawnpoint in level.allSpawnpoints )
	{
		local spawnpointClassname = spawnpoint.GetClassname()

		if ( spawnpointClassname == "info_spawnpoint_human" )
		{
			if ( spawnpoint.GetOrigin().z < visibleFogTop )
				spawnpoint.Destroy()
		}
		else if ( spawnpointClassname == "info_spawnpoint_titan" )
		{
			if ( spawnpoint.GetOrigin().z < maxTitanSpawnFogHeight )
				spawnpoint.Destroy()
		}
	}
}

function GameModeRemove( spawnpoint )
{
	local gameMode = GameRules.GetGameMode()
	switch ( gameMode )
	{
		// these modes use the "gamemode_tdm" spawn points
		case TEAM_DEATHMATCH:
		case PILOT_SKIRMISH:
		case LIVE_FIRE:
		case ATTRITION:
		case ELIMINATION:
		case TITAN_TAG:
		case SCAVENGER:
		case TITAN_ESCORT:
		case MARKED_FOR_DEATH_PRO:
		case MARKED_FOR_DEATH:
		case COOPERATIVE:
		// Titanfall Online's maps (Box, M.I.A., Nest) carry a "gamemode_survival" key that is off on every spawn point,
		// which left Box without any; its Survival maps are not in this game
		case SURVIVAL:
		// the multi team modes have no spawn points of their own either
		case FIRETEAM:
		case WINGMAN_FFA:
			gameMode = TEAM_DEATHMATCH
			break

		case ATDM:
			gameMode = ATDM
			break

		// these modes have custom spawnpoints designated with "gamemode_xxx" keys
		// case TITAN_RUSH:
		// 	gameMode = TITAN_RUSH
		// 	break
		
		case HEIST:
			// may rename, prototyping entities
			gameMode = BIG_BROTHER
			break

		case LAST_TITAN_STANDING:
		case WINGMAN_LAST_TITAN_STANDING:
		case TITAN_BRAWL:
		case TURBO_TITAN_BRAWL:
		case TURBO_TITAN_FFA:
		case TITAN_FFA:
		case TITAN_MFD:
		case TITAN_MFD_PRO:
		//case MARKED_FOR_DEATH_PRO: //Uncomment to use LTS spawns for Titan variant
			gameMode = LAST_TITAN_STANDING
			break

		case CAPTURE_THE_FLAG_PRO:
			gameMode = CAPTURE_THE_FLAG
			break

		case UPLINK:
			gameMode = CAPTURE_POINT
			break

		// Enable this when all maps have ffa spawns
		//case FFA:
		//case GUN_GAME:
		//	gameMode = FFA
		//	break

		case CAPTURE_THE_TITAN:
		case BIG_BROTHER:
		case CAPTURE_THE_FLAG:
		case CAPTURE_POINT:
		case EXFILTRATION:
		default:
			break
	}

	if ( IsSpawnpointRemovedByMap( spawnpoint ) )
	{
		spawnpoint.Destroy()
		return true
	}

	local gamemodeKey = "gamemode_" + gameMode
	if ( spawnpoint.HasKey( gamemodeKey ) && (spawnpoint.kv[gamemodeKey] == "0" || spawnpoint.kv[gamemodeKey] == "") )
	{
		// printt( "Removing spawnpoint " + spawnpoint.GetClassname() + " with " + gamemodeKey + " = \"" + spawnpoint.kv[gamemodeKey] + "\" at " + spawnpoint.GetOrigin() )
		spawnpoint.Destroy()
		return true
	}
	//printt( "keeping spawnpoint", spawnpoint.GetClassname() )

	return false
}

// A map lists the spawn points it cannot use in level.mapRemovedSpawnpoints, by origin: a converted map can carry some in
// places a player cannot leave (Kings Canyon's rooms under the terrain).
function IsSpawnpointRemovedByMap( spawnpoint )
{
	if ( !( "mapRemovedSpawnpoints" in level ) )
		return false

	local origin = spawnpoint.GetOrigin()
	foreach ( removed in level.mapRemovedSpawnpoints )
	{
		if ( DistanceSqr( origin, removed ) <= MAP_REMOVED_SPAWNPOINT_MATCH_DIST * MAP_REMOVED_SPAWNPOINT_MATCH_DIST )
			return true
	}
	return false
}

function OnTitanStartSpawn( spawn )
{
	level._titan_starts.append( spawn )
}

function InitSpawnpoints( spawnpoint )
{
	// printt( "InitSpawnPoints" )

	if ( GameModeRemove( spawnpoint ) )
		return

	spawnpoint.s.inUse <- false // for drop pod logic
	spawnpoint.s.lastUsedTime <- -9999.0

	if ( ShouldIgnoreVisibleToEnemies( spawnpoint ) )
		spawnpoint.s.ignoreVisible <- true

	// Survival has the Spectre team and up to 26 survivor teams. A spawn point that belongs to the IMC or the Militia
	// (every one on Titanfall Online's Box) would take none of them, so in Survival a spawn point is nobody's.
	// The multi team modes (Fireteam, Wingman FFA) put their players on the same team numbers.
	if ( GameRules.GetGameMode() == SURVIVAL || IsMultiTeamMode() )
		spawnpoint.s.spawnpointTeamOverrideFunc <- SurvivalSpawnpointTeam

	Assert( IsValid( spawnpoint ) )
	level.allSpawnpoints.append( spawnpoint )
}

function SurvivalSpawnpointTeam( spawnpointTeam, team )
{
	return TEAM_UNASSIGNED
}

function SpawnpointDisplay( spawnpoint )
{
	spawnpoint.EndSignal( "OnDeath" )
	local org = spawnpoint.GetOrigin()
	for ( ;; )
	{
		DebugDrawLine( org, org + Vector(0,0,100), 255, 255, 0, true, 10 )
		wait 10
	}
}

function InitSpawnsVisibleToTurret()
{
	// store all npc_turret_mega that can see a spawnpoint on that spawnpoint

	local turretMaxDistSq = 3000 * 3000 // - no idea what the actual distance is
	local turretArray = GetNPCArrayByClass( "npc_turret_mega" )

	foreach( turret in turretArray )
	{
		local eyePos = turret.EyePosition()
		foreach( spawnpoint in level.allSpawnpoints )
		{
			local origin = spawnpoint.GetOrigin() + Vector( 0,0,64 )
			if ( spawnpoint.GetClassname() == "info_spawnpoint_titan" )
				origin += Vector( 0,0,128 )

			if ( DistanceSqr( origin, eyePos ) > turretMaxDistSq )
				continue

			local trace = TraceLineSimple( eyePos, origin, turret )
			if ( trace < 0.99 )
				continue	// trace was blocked

			if ( !( "visibleToTurret" in spawnpoint.s ) )
				spawnpoint.s.visibleToTurret <- []
			spawnpoint.s.visibleToTurret.append( turret.weakref() )
		}
	}
}

function InitSpawnsVisibleToBBTurret()
{
	// store all npc_turret_mega that can see a spawnpoint on that spawnpoint

	local turretMaxDistSq = 3000 * 3000 // - no idea what the actual distance is
	local turretArray = GetNPCArrayByClass( "npc_turret_mega_bb" )

	foreach( turret in turretArray )
	{
		local eyePos = turret.EyePosition()
		foreach( spawnpoint in level.allSpawnpoints )
		{
			local origin = spawnpoint.GetOrigin() + Vector( 0,0,64 )
			if ( spawnpoint.GetClassname() == "info_spawnpoint_titan" )
				origin += Vector( 0,0,128 )

			if ( DistanceSqr( origin, eyePos ) > turretMaxDistSq )
				continue

			local trace = TraceLineSimple( eyePos, origin, turret )
			if ( trace < 0.99 )
				continue	// trace was blocked

			if ( !( "visibleToTurret" in spawnpoint.s ) )
				spawnpoint.s.visibleToTurret <- []
			spawnpoint.s.visibleToTurret.append( turret.weakref() )
		}
	}
}

function InitSpawnpointNearbyHardpoints()
{
	local highDist = 1000000.0 * 1000000.0
	foreach ( spawnpoint in level.allSpawnpoints )
	{
		local origin = spawnpoint.GetOrigin()

		local center = origin + Vector( 0, 0, 40 )

		spawnpoint.s.touchingHardpoint <- false

		local closestHardpoints = [null, null]
		local distsSq = [highDist, highDist]
		foreach( i, hardpoint in level.hardpoints )
		{
			local distSq = DistanceSqr( hardpoint.GetOrigin(), origin )

			if ( hardpoint.s.trigger.ContainsPoint( center ) )
			{
				// force this spawnpoint to associate with this hardpoint
				distSq = 0
				spawnpoint.s.touchingHardpoint = true
			}

			if ( distSq < distsSq[0] )
			{
				distsSq[1] = distsSq[0]
				closestHardpoints[1] = closestHardpoints[0]

				distsSq[0] = distSq
				closestHardpoints[0] = hardpoint
			}
			else if ( distSq < distsSq[1] )
			{
				distsSq[1] = distSq
				closestHardpoints[1] = hardpoint
			}
		}

		spawnpoint.s.hardpoint <- closestHardpoints[0]
		spawnpoint.s.hardpointNeighbor <- null
		spawnpoint.s.hardpointNeighborDist <- 0

		if ( closestHardpoints[1] )
		{
			local closestOrg = closestHardpoints[0].GetOrigin()
			local secondClosestOrg = closestHardpoints[1].GetOrigin()
			local dirToClosest = closestOrg - origin
			local hardpointAxis = secondClosestOrg - closestOrg
			local hardpointDistSq = DistanceSqr( closestOrg, secondClosestOrg )

			// if we're between the two hardpoints, use the second closest one as the "neighbor" hardpoint.
			if ( dirToClosest.Dot( hardpointAxis ) < 0 && distsSq[1] <= hardpointDistSq * 1.15 )
			{
				spawnpoint.s.hardpointNeighbor = closestHardpoints[1]
				spawnpoint.s.hardpointNeighborDist = distsSq[1]	// save the dist to the neighbouring hardpoint
			}
		}
	}

	// teamFallbackHardpoints are the hardpoints that a team uses for spawning when they don't own any hardpoints.
	level.teamFallbackHardpoints <- []
	level.teamFallbackHardpoints.resize( TEAM_COUNT )

	Assert( TEAM_MILITIA == TEAM_IMC + 1 )
	for ( local team = TEAM_IMC; team <= TEAM_MILITIA; team++ )
	{
		local teamStartSpawnpoints = SpawnPoints_GetPilotStart( team )

		if ( teamStartSpawnpoints.len() == 0 )
		{
			level.teamFallbackHardpoints[team] = null
			continue
		}

		local origin = teamStartSpawnpoints[0].GetOrigin()

		local closestDistSq = highDist
		// pick the closest hardpoint to any one of the start spawnpoints
		foreach( hardpoint in level.hardpoints )
		{
			local distSq = DistanceSqr( hardpoint.GetOrigin(), origin )
			if ( distSq < closestDistSq )
			{
				closestDistSq = distSq
				level.teamFallbackHardpoints[team] = hardpoint
			}
		}
	}

	level.teamFallbackHardpoints[TEAM_UNASSIGNED] = null
}

// for debugging
function SpawnpointShowHardpoints()
{
	thread SpawnpointShowHardpointsThread()
}

function SpawnpointShowHardpointsThread()
{
	local interval = 1
	while( 1 )
	{
		foreach ( spawnpoint in level.allSpawnpoints )
		{
			if ( !IsValid( spawnpoint ) )
				continue
			if ( spawnpoint.GetClassname().find( "_start" ) != null )
				continue
			if ( spawnpoint.GetClassname().find( "_human" ) == null )
				continue
			if ( !("hardpoint" in spawnpoint.s) )
				continue

			if ( IsValid( spawnpoint.s.hardpoint ) )
				DebugDrawLine( spawnpoint.s.hardpoint.GetOrigin(), spawnpoint.GetOrigin(), 255,255,255, true, interval + 0.05 )
			if ( IsValid( spawnpoint.s.hardpointNeighbor ) )
				DebugDrawLine( spawnpoint.s.hardpointNeighbor.GetOrigin(), spawnpoint.GetOrigin(), 255,128,0, true, interval + 0.05 )
		}

		wait interval
	}
}

function Spawning_HardpointChangedTeams( hardpoint, oldteam, newteam )
{
	Assert( oldteam != newteam )

	level.teamFallbackHardpoints[newteam] = null

	if ( oldteam != TEAM_UNASSIGNED )
	{
		local teamHasAnyHardpoint = false
		foreach( otherHardpoint in level.hardpoints )
		{
			if ( otherHardpoint.GetTeam() == oldteam )
			{
				teamHasAnyHardpoint = true
				break
			}
		}

		if ( !teamHasAnyHardpoint )
			level.teamFallbackHardpoints[oldteam] = hardpoint
	}

	// if either team has a fallback that belongs to the enemy, and there's a neutral point anywhere, switch their fallback to the neutral point.
	// helps avoid spawn camping.

	Assert( TEAM_MILITIA == TEAM_IMC + 1 )
	for ( local team = TEAM_IMC; team <= TEAM_MILITIA; team++ )
	{
		local fallback = level.teamFallbackHardpoints[team]
		if ( fallback == null )
			continue

		if ( fallback.GetTeam() == TEAM_UNASSIGNED )
			continue

		local teamStartSpawnpoints = SpawnPoints_GetPilotStart( team )

		local startOrigin
		if ( teamStartSpawnpoints.len() == 0 )
			startOrigin = Vector( 0, 0, 0 ) // whatever
		else
			startOrigin = teamStartSpawnpoints[0].GetOrigin()

		local closestDistSq = 1000000.0 * 1000000.0
		// pick the closest hardpoint to any one of the start spawnpoints
		foreach( hardpoint in level.hardpoints )
		{
			if ( hardpoint.GetTeam() != TEAM_UNASSIGNED )
				continue

			local distSq = DistanceSqr( hardpoint.GetOrigin(), startOrigin )
			if ( distSq < closestDistSq )
			{
				closestDistSq = distSq
				level.teamFallbackHardpoints[team] = hardpoint
			}
		}
	}
}

function ShouldIgnoreVisibleToEnemies( spawnpoint )
{
	local classname = spawnpoint.GetClassname()

	switch( classname )
	{
//		case "info_spawnpoint_droppod":
//		case "info_spawnpoint_titan":
		case "info_spawnpoint_titan_start":
		case "info_spawnpoint_human_start":
//		case "info_spawnpoint_dropship":
			return true
		default:
			return false
	}
}

function PrintHorribleWarning( msg )
{
	printl( "******************************************************************************************************************************************" )
	printl( "******************************************************************************************************************************************" )
	printt( msg )
	printl( "******************************************************************************************************************************************" )
	printl( "******************************************************************************************************************************************" )
}


function NoSpawnpointsFallback()
{
	PrintHorribleWarning( "WARNING: THIS MAP (" + GetMapName() + ") HAS NO SPAWNPOINTS\nSpawning at a random info_spawnpoint_titan" )

	local spawnpoints = SpawnPoints_GetTitan()
	if ( !spawnpoints.len() )
	{
		//printt( "Also, no info_spawnpoint_titan." )
		local start = GetEnt( "info_player_start" )
		Assert( start, "Also, no info_player_start" )

		return start
	}

	local idx = RandomInt( 0, spawnpoints.len() )
	return spawnpoints[idx]
}

function SpawnPoints_ScriptInitRatings( player )
{
	local frontline = GetCurrentFrontline()

	if ( frontline != null )
	{
		// get frontline stuff
		local spawnDir = GetTeamCombatDir( frontline, player.GetTeam() ) * -1
		local offsetOrigin = frontline.frontlineCenter + spawnDir * FRONTLINE_PLAYER_SPAWN_OFFSET

		SpawnPoints_InitFrontlineData( offsetOrigin, spawnDir, frontline.frontlineVector, frontline.frontlineCenter, frontline.width )
	}

	SpawnPoints_InitRatings( player )
}

function SpawnRandomTitan()
{
 	local spawnpoints = SpawnPoints_GetTitan()
	if ( !spawnpoints.len() )
		return null

	local spawnpoint = spawnpoints[ RandomInt( spawnpoints.len() ) ]

	local titans = GetAllTitans()
	local numIMC = 0
	local numMilitia = 0
	foreach ( titan in titans )
	{
		if ( titan.GetTeam() == TEAM_IMC )
			numIMC++
		else
			numMilitia++
	}

	local team = RandomInt(2) ? TEAM_IMC : TEAM_MILITIA
	if ( numIMC > numMilitia )
		team = TEAM_MILITIA
	else if ( numMilitia > numIMC )
		team = TEAM_IMC

	local table 	= CreateDefaultNPCTitanTemplate( team )
	table.title 	= "Random Titan"
	table.weapon	= "mp_titanweapon_xo16"
	table.origin 	= spawnpoint.GetOrigin()
	table.angles 	= spawnpoint.GetAngles()

	return SpawnNPCTitan( table )
}

function FindSpawnPoint( player, isTitan = false, spawnDataIndex = null )
{
	Assert( IsValid( player ), player + " is invalid!" )
	//printl( "***************************************************************************" )
	//printl( "***************************************************************************" )
	//printl( "***************************************************************************\n" )
	//printt( "FindSpawnPoint( " + player + ")" )
	local spawnpointType
	if ( isTitan )
 		spawnpointType = "info_spawnpoint_titan"
 	else
 		spawnpointType = "info_spawnpoint_human"

 	printl( "FindSpawnPoint: isTitan = " + isTitan + ", spawnpointType = " + spawnpointType )

	if ( file.cycleSpawns )
	{
		local index = file.cycleSpawnIndex
		file.cycleSpawnIndex = ( file.cycleSpawnIndex + 1 ) % file.cycleSpawnArray.len()

		printt( "Spawn", index ,"of", file.cycleSpawnArray.len() )

		return file.cycleSpawnArray[ index ]
	}

	local team = player.GetTeam()
 	local spawnpoints = isTitan ? SpawnPoints_GetTitan() : SpawnPoints_GetPilot()
	//printt( "spawnpoints.len()" + spawnpoints.len() )

	if ( !spawnpoints.len() )
		return null

	SpawnPoints_ScriptInitRatings( player )
	local spawnDataToken = BeginSpawnDataTelemetry( player, spawnDataIndex )

	if ( isTitan )
	{
		foreach ( spawnpoint in spawnpoints )
			level.spawnRatingFunc_Generic( TD_TITAN, spawnpoint, team, player )

		SpawnPoints_SortTitan()
	}
	else
	{
		foreach ( spawnpoint in spawnpoints )
			level.spawnRatingFunc_Pilot( TD_WALLRUN, spawnpoint, team, player )

		SpawnPoints_SortPilot()
	}
	EndSpawnDataTelemetry( player, spawnDataToken )

	// Survival's closing ring: only the spawn points inside it (mp/_survival_ring.nut)
	spawnpoints = SurvivalRing_FilterSpawnpoints( isTitan ? SpawnPoints_GetTitan() : SpawnPoints_GetPilot() )

	local spawnpoint = GetBestSpawnpoint( player, spawnpoints, spawnpointType )
	if ( !spawnpoint )
		return null

	spawnpoint.s.lastUsedTime = Time()
	player.SetLastSpawnPoint( spawnpoint )

	return spawnpoint
}



function FindStartSpawnPoint( player, isTitan = false, spawnDataIndex = null )
{
	printl( "***************************************************************************" )
	printl( "***************************************************************************" )
	printl( "***************************************************************************\n" )
	printt( "FindStartSpawnPoint( " + player + ")" )
	local spawnpointType
	if ( isTitan )
 		spawnpointType = "info_spawnpoint_titan_start"
 	else
 		spawnpointType = "info_spawnpoint_human_start"

 	printl( "FindStartSpawnPoint: isTitan = " + isTitan + ", spawnpointType = " + spawnpointType )

	local team = player.GetTeam()

	// Fireteam and Wingman FFA: the maps only have start points for the IMC and the Militia. Each team starts together
	// at its own place, see mp/_multi_team. Titans drop the stock way.
	if ( !isTitan && IsMultiTeamMode() )
		return MultiTeam_FindStartSpawnPoint( player, spawnDataIndex )

	// Survival on a map that lists its points of interest (Kings Canyon): each team starts at a point of interest of its own,
	// see Survival_FindStartSpawnPoint in mp/_gamemode_survival
	if ( !isTitan && GameRules.GetGameMode() == SURVIVAL && level.pointsOfInterest )
		return Survival_FindStartSpawnPoint( player, spawnDataIndex )

	// The Titan FFA modes have no sides, so every start point is available to every player
	local startTeam = ( GameRules.GetGameMode() == TITAN_FFA || GameRules.GetGameMode() == TURBO_TITAN_FFA ) ? TEAM_ANY : team
	local spawnpoints = isTitan ? SpawnPoints_GetTitanStart( startTeam ) : SpawnPoints_GetPilotStart( startTeam )
	printt( "spawnpoints.len()" + spawnpoints.len() )

	printt( "team # " + team )

	if ( !spawnpoints.len() )
	{
		PrintHorribleWarning( "WARNING: THIS MAP (" + GetMapName() + ") HAS NO STARTSPAWNPOINTS FOR TEAM " + team )

		return FindSpawnPoint( player, isTitan, spawnDataIndex )
	}

	SpawnPoints_ScriptInitRatings( player )
	local spawnDataToken = BeginSpawnDataTelemetry( player, spawnDataIndex )

	if ( isTitan )
	{
		foreach ( spawnpoint in spawnpoints )
			level.spawnRatingFunc_Generic( TD_TITAN, spawnpoint, team, player )

		SpawnPoints_SortTitanStart()
	}
	else
	{
		foreach ( spawnpoint in spawnpoints )
			level.spawnRatingFunc_Pilot( TD_WALLRUN, spawnpoint, team, player )

		SpawnPoints_SortPilotStart()
	}
	EndSpawnDataTelemetry( player, spawnDataToken )

	local spawnpoint = GetBestSpawnpoint( player, spawnpoints, spawnpointType, true )
	if ( !spawnpoint )
		return null

	spawnpoint.s.lastUsedTime = Time()
	player.SetLastSpawnPoint( spawnpoint )

	return spawnpoint
}

function FindClosestSpawnPoint( player, originPoint, isTitan = false, spawnDataIndex = null )
{
	Assert( IsValid( player ), player + " is invalid!" )
	//printl( "***************************************************************************" )
	//printl( "***************************************************************************" )
	//printl( "***************************************************************************\n" )
	//printt( "FindSpawnPoint( " + player + ")" )
	local spawnpointType
	if ( isTitan )
 		spawnpointType = "info_spawnpoint_titan"
 	else
 		spawnpointType = "info_spawnpoint_human"

 	printl( "FindSpawnPoint: isTitan = " + isTitan + ", spawnpointType = " + spawnpointType )

	if ( file.cycleSpawns )
	{
		local index = file.cycleSpawnIndex
		file.cycleSpawnIndex = ( file.cycleSpawnIndex + 1 ) % file.cycleSpawnArray.len()

		printt( "Spawn", index ,"of", file.cycleSpawnArray.len() )

		return file.cycleSpawnArray[ index ]
	}

	local team = player.GetTeam()
 	local spawnpoints = isTitan ? SpawnPoints_GetTitan() : SpawnPoints_GetPilot()
	//printt( "spawnpoints.len()" + spawnpoints.len() )

	if ( !spawnpoints.len() )
		return null

	SpawnPoints_ScriptInitRatings( player )
	local spawnDataToken = BeginSpawnDataTelemetry( player, spawnDataIndex )

	if ( isTitan )
	{
		foreach ( spawnpoint in spawnpoints )
			level.spawnRatingFunc_Generic( TD_TITAN, spawnpoint, team, player )

		SpawnPoints_SortTitan()
	}
	else
	{
		foreach ( spawnpoint in spawnpoints )
			level.spawnRatingFunc_Pilot( TD_WALLRUN, spawnpoint, team, player )

		SpawnPoints_SortPilot()
	}
	EndSpawnDataTelemetry( player, spawnDataToken )

	spawnpoints = isTitan ? SpawnPoints_GetTitan() : SpawnPoints_GetPilot()

	local spawnpoint = GetBestClosestSpawnpoint( player, originPoint, spawnpoints, spawnpointType )
	if ( !spawnpoint )
		return null

	spawnpoint.s.lastUsedTime = Time()
	player.SetLastSpawnPoint( spawnpoint )

	return spawnpoint
}

function FilterSpawnpointsByTeam( spawnpoints, team )
{
	local oldspawnpoints = clone spawnpoints
	//printt( "oldspawnpoints " + oldspawnpoints.len() )
	spawnpoints.clear()
	//printt( "spawnpoints after clear() " + spawnpoints.len() )

	foreach ( spawnpoint in oldspawnpoints )
	{
		//printt( "spawn team: " + spawnpoint.GetTeam() )
		if ( spawnpoint.GetTeam() != team )
			continue

		spawnpoints.append( spawnpoint )
	}
	//printt( "post filter spawnspoints " + spawnpoints.len() )
}


function GetBestSpawnpoint( player, spawnpoints, spawnpointType, loopAll = false )
{
	// Only fully safe spawnpoints are eligible. Exhaustion is handled by the retry owner.

	local team = player.GetTeam()
	local count = (spawnpoints.len() + 1) / 2

	if ( loopAll )
		count = spawnpoints.len()

	local spawnpoint = GetFirstValidSpawnpoint( spawnpoints, team, count, false, player )

	if ( !spawnpoint && count < spawnpoints.len() )
		spawnpoint = GetFirstValidSpawnpoint( spawnpoints, team, spawnpoints.len(), false, player )

	if ( !spawnpoint )
	{
		PrintNoValidSpawnpoint( spawnpointType, spawnpoints, player, team )

		//if ( !level.isTestmap )
			NotifyClientOfBadSpawn( player, "SpawnIssueInvalid" )
	}

	if ( spawnpoint )
	{
		//if ( !level.isTestmap )
			DebugCheckSpawnpointVsEnemies( player, spawnpoint, team )
	}

	return spawnpoint
}

function GetBestClosestSpawnpoint( player, originPoint, spawnpoints, spawnpointType, loopAll = false )
{
	// Only fully safe spawnpoints are eligible. Exhaustion is handled by the retry owner.

	local team = player.GetTeam()

	foreach ( point in spawnpoints )
	{
		if ( Distance( point.GetOrigin(), originPoint ) > 500 ) // Is > 500 actually too far? idk
			ArrayRemove( spawnpoints, point )
	}

	if ( !spawnpoints.len() )
	{
		PrintNoValidSpawnpoint( spawnpointType, spawnpoints, player, team )
		NotifyClientOfBadSpawn( player, "SpawnIssueInvalid" )
		return null
	}

	spawnpoints = ArrayClosest( spawnpoints, originPoint )

	local count = (spawnpoints.len() + 1) / 2
	if ( loopAll )
		count = spawnpoints.len()

	local spawnpoint = GetFirstValidSpawnpoint( spawnpoints, team, count, false, player )

	if ( !spawnpoint && count < spawnpoints.len() )
		spawnpoint = GetFirstValidSpawnpoint( spawnpoints, team, spawnpoints.len(), false, player )

	if ( !spawnpoint )
	{
		PrintNoValidSpawnpoint( spawnpointType, spawnpoints, player, team )

		//if ( !level.isTestmap )
			NotifyClientOfBadSpawn( player, "SpawnIssueInvalid" )
	}

	if ( spawnpoint )
	{
		//if ( !level.isTestmap )
			DebugCheckSpawnpointVsEnemies( player, spawnpoint, team )
	}

	return spawnpoint
}

function GetFirstValidSpawnpoint( spawnpoints, team, count, ignoreVisible = false, player = null )
{
	for( local i = 0; i < count; i++ )
	{
		if ( !IsSpawnpointValid( spawnpoints[i], team, ignoreVisible, player ) )
			continue

		return spawnpoints[i]
	}
	return null
}

function SpawnPoint_HardpointScore( spawnpoint, team )
{
	if ( !("hardpoint" in spawnpoint.s) )
		return 0

	local score = 0
	local otherTeam = team == TEAM_IMC ? TEAM_MILITIA : TEAM_IMC

	local hardpoint = spawnpoint.s.hardpoint
	local hardpointTeam = hardpoint.GetTeam()
	local hardpointNeighborTeam
	if ( spawnpoint.s.hardpointNeighbor )
		hardpointNeighborTeam = spawnpoint.s.hardpointNeighbor.GetTeam()
	else
		hardpointNeighborTeam = null

	if ( hardpoint == level.teamFallbackHardpoints[team] )
	{
		score += 4.0

		// try to avoid spawnpoints that are inside enemy hardpoints
		if ( hardpointTeam == otherTeam && spawnpoint.s.touchingHardpoint )
			score -= 10.0

		// extra bonus if this spawnpoint is "behind" the hardpoint
		if ( hardpointNeighborTeam != otherTeam )
			score += 2.0
	}
	else if ( hardpoint == level.teamFallbackHardpoints[otherTeam] )
	{
		// treat as neutral
	}
	else if ( hardpointTeam == team )
	{
		if ( hardpoint.GetHardpointState() == CAPTURE_POINT_STATE_CAPTURED )
			score += 4.0
		else
			score += 2.0

		// prefer the spawnpoints closer to the enemy or neutral hardpoint (i.e. near the front line)
		if ( hardpointNeighborTeam != null && hardpointNeighborTeam != team )
			score += 2.0
	}
	else if ( hardpointTeam == otherTeam )
	{
		score -= 10.0

		// slightly favor the spawnpoints closer to the friendly hardpoint (i.e. near the front line)
		if ( hardpointNeighborTeam == team )
			score += 2.0

		// try extra hard to avoid spawnpoints that are inside enemy hardpoints
		if ( spawnpoint.s.touchingHardpoint )
			score -= 10.0
	}

	return score
}


function EnemyTeam( team )
{
	if ( team == TEAM_IMC )
		return TEAM_MILITIA
	else if ( team == TEAM_MILITIA )
		return TEAM_IMC

	Assert( 0, "invalid team for EnemyTeam" )
}

function DebugPrintRatings( string, rating )
{
	if ( !rating )
		return
	printt( "  - " + string + ":" + rating )
}


function IsSpawnDataIndexValid( index )
{
	return index != null && type( index ) == "integer" && index >= 0 && index < level.spawnData.len()
}


function BeginSpawnDataTelemetry( player, index )
{
	if ( !IsHighPerfDevServer() || !IsSpawnDataIndexValid( index ) )
		return null

	if ( !( "spawnDataTelemetry" in player.s ) )
		player.s.spawnDataTelemetry <- null

	local token = UniqueString( "spawn_data" )
	player.s.spawnDataTelemetry = { token = token, index = index }
	return token
}


function EndSpawnDataTelemetry( player, token )
{
	if ( token == null || !IsValid( player ) )
		return

	if ( !( "spawnDataTelemetry" in player.s ) || player.s.spawnDataTelemetry == null )
		return

	if ( player.s.spawnDataTelemetry.token == token )
		player.s.spawnDataTelemetry = null
}


function GetSpawnDataIndexForPlayer( player )
{
	if ( !IsValid( player ) || !( "spawnDataTelemetry" in player.s ) )
		return null

	local telemetry = player.s.spawnDataTelemetry
	if ( telemetry == null || !IsSpawnDataIndexValid( telemetry.index ) )
		return null

	return telemetry.index
}


function AddSpawnPointDebugRatingData( spawnpoint, team, rating, player )
{
	// store data for the spawnpoint
	local spawnpointTable = spawnpoint.GetRatingData()

	local reason = SpawnDataIsSpawnpointInvalid( spawnpoint, team )
	spawnpointTable.origin <- spawnpoint.GetOrigin()
	spawnpointTable.reason <- reason
	spawnpointTable.isValid <- reason ? false : true

	local spawnDataIndex = GetSpawnDataIndexForPlayer( player )
	if ( spawnDataIndex != null )
	{
		// store rating for the spawnpoint
		spawnpointTable.rating <- rating

		// add this spawnpoint to the owning player's spawnpointData array
		level.spawnData[ spawnDataIndex ].spawnpointData.append( spawnpointTable )
	}
}


function RateFrontLinePlayerSpawnpoint( checkclass, spawnpoint, team, player = null )
{
	local frontlineRating = spawnpoint.CalculateFrontlineRating()
	local ratingWithPetTitan = frontlineRating

	if ( frontlineRating > 0 )
		ratingWithPetTitan = frontlineRating * 0.25

	local rating = spawnpoint.CalculateRating( checkclass, team, frontlineRating, ratingWithPetTitan )

	if ( IsHighPerfDevServer() )
		AddSpawnPointDebugRatingData( spawnpoint, team, rating, player )
}


function AccumulateFFASpawnEntityRelationship(
	result,
	spawnOrigin,
	entity,
	friendlyScale,
	enemyScale )
{
	local friendlyNearDistance
	local friendlyFarDistance
	local enemyNearDistance
	local enemyFarDistance
	local friendlyMultiplier
	local enemyMultiplier

	if ( entity.IsTitan() )
	{
		friendlyNearDistance = 0.0
		friendlyFarDistance = 1536.0
		enemyNearDistance = 0.0
		enemyFarDistance = 2048.0
		friendlyMultiplier = 0.25
		enemyMultiplier = -10.0
	}
	else if ( entity.IsPlayer() )
	{
		friendlyNearDistance = 0.0
		friendlyFarDistance = 1536.0
		enemyNearDistance = 0.0
		enemyFarDistance = 2048.0
		friendlyMultiplier = 1.75
		enemyMultiplier = -6.0
	}
	else
	{
		friendlyNearDistance = 512.0
		friendlyFarDistance = 1024.0
		enemyNearDistance = 512.0
		enemyFarDistance = 1024.0
		friendlyMultiplier = file.spawnRatingFriendlyAIValue
		enemyMultiplier = -1.0
	}

	local distance = Distance( spawnOrigin, entity.GetOrigin() )
	local friendlyProximity = GraphCapped(
		distance,
		friendlyNearDistance,
		friendlyFarDistance,
		1.0,
		0.0 )
	local enemyProximity = GraphCapped(
		distance,
		enemyNearDistance,
		enemyFarDistance,
		1.0,
		0.0 )

	result.ratingDelta +=
		enemyProximity * enemyMultiplier * enemyScale
		- friendlyProximity * friendlyMultiplier * friendlyScale
	if ( entity.IsTitan() )
		result.enemyTitanRating += enemyProximity
	else if ( entity.IsPlayer() )
		result.enemyPilotRating += enemyProximity
}


function GetFFASpawnRelationshipDelta( spawnpoint, player )
{
	local result = {}
	result.ratingDelta <- 0.0
	result.enemyTitanRating <- 0.0
	result.enemyPilotRating <- 0.0

	local spawnOrigin = spawnpoint.GetOrigin()
	local friendlyScale = 1.0
	local enemyScale = 1.0
	local petTitan = player.GetPetTitan()
	local petRating = 0.0
	if ( IsAlive( petTitan ) )
	{
		petRating = GraphCapped(
			Distance( spawnOrigin, petTitan.GetOrigin() ),
			0.0,
			5000.0,
			1.0,
			0.0 )
		if ( petRating > 0.0 )
		{
			friendlyScale = 0.25
			enemyScale = 0.5
		}
	}

	foreach ( otherPlayer in GetPlayerArray() )
	{
		if ( otherPlayer == player
			|| otherPlayer.GetTeam() != player.GetTeam()
			|| !IsAlive( otherPlayer ) )
			continue

		AccumulateFFASpawnEntityRelationship(
			result,
			spawnOrigin,
			otherPlayer,
			friendlyScale,
			enemyScale )
	}

	foreach ( npc in GetNPCArray() )
	{
		if ( npc.GetTeam() != player.GetTeam() || !IsAlive( npc ) )
			continue

		local owner = GetEntityOwningPlayer( npc )
		if ( !IsValid( owner ) || owner == player )
			continue

		AccumulateFFASpawnEntityRelationship(
			result,
			spawnOrigin,
			npc,
			friendlyScale,
			enemyScale )
	}

	if ( petRating > 0.0 )
	{
		local nativeHasNearbyEnemy =
			spawnpoint.NearbyEnemyScore( player.GetTeam(), "titan" ) > 0.2
			|| spawnpoint.NearbyEnemyScore( player.GetTeam(), "wallrun" ) > 0.2
		local ffaHasNearbyEnemy =
			nativeHasNearbyEnemy
			|| result.enemyTitanRating > 0.2
			|| result.enemyPilotRating > 0.2
		if ( !nativeHasNearbyEnemy && ffaHasNearbyEnemy )
			result.ratingDelta += petRating * ( 1.75 - 10.0 )
	}

	return result.ratingDelta
}


function RateSpawnpoint_Generic( checkclass, spawnpoint, team, player = null )
{
	local hardpointRating = SpawnPoint_HardpointScore( spawnpoint, team )
	local ratingWithPetTitan = hardpointRating

	// if we have a pet rating lower the influence of some other ratings
	if ( 0.0 > hardpointRating && hardpointRating > -3.5 )
		ratingWithPetTitan = hardpointRating * 0.25

	if ( IsFFABased() && IsValid( player ) )
	{
		local relationshipDelta = GetFFASpawnRelationshipDelta( spawnpoint, player )
		hardpointRating += relationshipDelta
		ratingWithPetTitan += relationshipDelta
	}

	local rating = spawnpoint.CalculateRating( checkclass, team, hardpointRating, ratingWithPetTitan )

	if ( IsHighPerfDevServer() )
		AddSpawnPointDebugRatingData( spawnpoint, team, rating, player )
}


/*
function CodeCallback_SpawnpointDebugText( spawnpoint, team )
{
	// This is displayed in the spawnpoint's ent_text.
	// Should return an array of key-value pair arrays.
	// Example: [["test", 3.6], ["test2", "val"]]

	local player = null
	local players = GetPlayerArray()
	if ( players.len() == 1 )
		player = players[0]

	local e
	if ( spawnpoint.GetClassname().find( "titan" ) != null )
		e = level.spawnRatingFunc_Generic( spawnpoint, team, player )
	else
		e = level.spawnRatingFunc_Pilot( spawnpoint, team, player )

	local res = []
	foreach ( k,v in e )
	{
		res.append( [k, v] )
	}

	if ( "hardpoint" in spawnpoint.s )
	{
		if ( spawnpoint.s.hardpoint )
			res.append( ["hardpoint", GetHardpointStringID( spawnpoint.s.hardpoint.GetHardpointID() )] )
		if ( spawnpoint.s.hardpointNeighbor )
			res.append( ["hardpointNeighbor", GetHardpointStringID( spawnpoint.s.hardpointNeighbor.GetHardpointID() )] )

		if ( spawnpoint.s.hardpoint == level.teamFallbackHardpoints[team] )
			res.append( ["Hardpoint fallback for this team", ""] )
	}
	return res
}
*/

function IsSpawnpointVisibleToOpponents( spawnpoint, team )
{
	if ( IsFFABased() )
		return spawnpoint.IsVisibleToEnemies( TEAM_IMC ) || spawnpoint.IsVisibleToEnemies( TEAM_MILITIA )

	return spawnpoint.IsVisibleToEnemies( team )
}


function IsSpawnpointSafeIgnoringReservation( spawnpoint, team, ingoreVisible = false, player = null )
{
	if ( !IsValid( spawnpoint ) )
		return false

	local spawnpointTeam = spawnpoint.GetTeam()

	if ( "spawnpointTeamOverrideFunc"  in spawnpoint.s )
		spawnpointTeam = spawnpoint.s.spawnpointTeamOverrideFunc( spawnpointTeam, team )

	if ( (spawnpointTeam > 0) && (spawnpointTeam != team) )
		return false

	if ( spawnpoint.IsOccupied() )
		return false

	if ( IsSpawnpointVisibleToTurret( spawnpoint, team, player ) )
		return false

	if ( IsSpawnpointNearGrenade( spawnpoint, team, player ) )
		return false

	if ( !( "ignoreVisible" in spawnpoint.s ) && IsSpawnpointVisibleToOpponents( spawnpoint, team ) && !ingoreVisible )
		return false

	if ( IsSpawnpointInNoSpawnArea( spawnpoint, team ) )
		return false

	return true
}


function IsReservedSpawnpointValid( spawnpoint, team, player = null )
{
	return IsSpawnpointSafeIgnoringReservation( spawnpoint, team, false, player )
}


function IsSpawnpointValid( spawnpoint, team, ingoreVisible = false, player = null )
{
	if ( !IsValid( spawnpoint ) || spawnpoint.s.inUse )
		return false

	if ( !IsSpawnpointSafeIgnoringReservation( spawnpoint, team, ingoreVisible, player ) )
		return false

	if ( Time() < spawnpoint.s.lastUsedTime + SPAWNPOINT_USE_COOLDOWN )
		return false

	return true
}


function IsSpawnpointNearGrenade( spawnpoint, team, player = null )
{
	local grenadeArray
	if ( IsMultiTeamMode() )
	{
		// several enemy teams: every grenade that is not of the spawning player's team
		grenadeArray = []
		foreach ( grenade in GetProjectileArrayEx( "npc_grenade_frag", -1, spawnpoint.GetOrigin(), 1000 ) )
		{
			if ( IsValid( grenade ) && grenade.GetTeam() != team )
				grenadeArray.append( grenade )
		}
	}
	else if ( IsFFABased() )
	{
		grenadeArray = GetProjectileArrayEx( "npc_grenade_frag", TEAM_IMC, spawnpoint.GetOrigin(), 1000 )
		grenadeArray.extend( GetProjectileArrayEx( "npc_grenade_frag", TEAM_MILITIA, spawnpoint.GetOrigin(), 1000 ) )
	}
	else
	{
		grenadeArray = GetProjectileArrayEx( "npc_grenade_frag", GetEnemyTeam( team ), spawnpoint.GetOrigin(), 1000 )
	}

	foreach( grenade in grenadeArray )
	{
 		if ( !IsValid( grenade ) )
			continue

		if ( IsFFABased() && IsValid( player ) && ShouldPreventFriendlyFire( grenade, player ) )
			continue

 		local radius = grenade.GetDamageRadius() * 2.0
		radius *= radius
		local distSqr = DistanceSqr( spawnpoint.GetOrigin(), grenade.GetOrigin() )
		if ( distSqr < radius )
			return true
	}

	return false
}

function IsSpawnpointVisibleToTurret( spawnpoint, team, player = null )
{
	if ( "visibleToTurret" in spawnpoint.s )
	{
		foreach( turret in spawnpoint.s.visibleToTurret )
		{
			if ( !IsValid( turret ) )
				continue

			local turretState = turret.GetTurretState()
			if ( turretState != TURRET_ACTIVE && turretState != TURRET_SEARCHING )
				continue

			local turretTeam = turret.GetTeam()
			if ( turretTeam == TEAM_UNASSIGNED )
				continue

			if ( IsFFABased() )
			{
				if ( IsValid( player ) && ShouldPreventFriendlyFire( turret, player ) )
					continue
			}
			else if ( turretTeam == team )
			{
				continue
			}

			// if I get to here an enemy turret is active and can see the spawnpoint
			return true
		}
	}
	return false
}

function IsSpawnpointInNoSpawnArea( spawnpoint, team )
{
	PerfStart( PerfIndexServer.NoSpawnAreaCheck )

	local origin = spawnpoint.GetOrigin()

	local result = false

	foreach( area in file.noSpawnArea )
	{
		if ( !IsFFABased() && area.team == team )
			continue

		if ( DistanceSqr( origin, area.origin ) > area.lengthSqr )
			continue

		if ( !area.rectangle )
		{
			PerfEnd( PerfIndexServer.NoSpawnAreaCheck )
			return true	// inside radius of no spawn area, return true
		}
		// check to see if it's inside the rectangle
		local lowerVector = origin - area.lowerRight
		local upperVector = origin - area.upperLeft
		if ( area.forward.Dot( lowerVector ) < 0 )
			continue
		if ( area.left.Dot( lowerVector ) < 0 )
			continue
		if ( area.right.Dot( upperVector ) < 0 )
			continue

		PerfEnd( PerfIndexServer.NoSpawnAreaCheck )
		return true	// inside the rectangle, return true
	}

	PerfEnd( PerfIndexServer.NoSpawnAreaCheck )
	return false
}

/*
	if you only pass length it will treat it as a circle and use the length as the radius.
	if you pass the length, width and angles it will become a rectangle the extends from the origin out.
	direction is based on the forward vector of the angles passed.
*/
function CreateNoSpawnArea( team, origin, timeout, length, width = null, angles = null )
{
	local area = {}
	area.team <- team
	area.origin <- origin
	area.lengthSqr <- length * length
	area.rectangle <- width == null ? false : true

//	local debugLineDuration = timeout
//	if ( debugLineDuration < 0 )
//		debugLineDuration = 9999

	if ( area.rectangle )
	{
		Assert( angles )
		area.forward <- angles.AnglesToForward()
		area.right <- angles.AnglesToRight()
		area.left <- area.right * -1
		area.lowerRight <- origin + area.right * ( width / 2 )
		area.upperLeft <- origin + area.forward * length - area.right * ( width / 2 )


//		DebugDrawLine( area.lowerRight, area.lowerRight + area.left * width, 255, 0, 0, true, debugLineDuration )
//		DebugDrawLine( area.lowerRight, area.lowerRight + area.forward * length, 255, 100, 0, true, debugLineDuration )
//		DebugDrawLine( area.upperLeft, area.upperLeft + area.forward * -length, 255, 100, 0, true, debugLineDuration )
//		DebugDrawLine( area.upperLeft, area.upperLeft + area.right * width, 255, 100, 0, true, debugLineDuration )
	}
	else
	{
//		DebugDrawCircle( origin, Vector( 0,0,0 ), length, 0, 100, 255, debugLineDuration )
	}

	local id = UniqueString( Time() )
	file.noSpawnArea[id] <- area

	if ( timeout >= 0 )
		thread NoSpawnAreaTimeout( id, timeout )

	return id
}

function NoSpawnAreaTimeout( id, timeout )
{
	wait timeout
	DeleteNoSpawnArea( id )
}

function DeleteNoSpawnArea( id )
{
	if ( id in file.noSpawnArea )
		delete file.noSpawnArea[ id ]
}

function IsSpawnpointValidDrop( spawnpoint, team )
{
	// check if drop pod is en route to this spawnpoint
	if ( spawnpoint.s.inUse )
		return false;

	// ensure spawnpoint is not occupied (i.e. would spawn inside another player or object )
	if ( spawnpoint.IsOccupied() )
		return false;

	return true
}

function PrintNoValidSpawnpoint( spawnpointType, spawnpoints, player, team )
{
	//printt( "No valid " + spawnpointType + " spawnpoint could be found for " + player + " at time " + Time() )

	local inUseCount = 0
	local visibleCount = 0
	local occupiedCount = 0

	foreach ( spawnpoint in spawnpoints )
	{
		if ( spawnpoint.s.inUse )
			inUseCount++

		if ( IsSpawnpointVisibleToOpponents( spawnpoint, team ) )
			visibleCount++

		if ( spawnpoint.IsOccupied() )
			occupiedCount++
	}

	//printt( "Out of " + spawnpoints.len() + " spawnpoints:" )
	printl( "   SPAWNING BUG " + player.GetPlayerName() + " using: " + spawnpointType  )
	printl( " " + inUseCount + " are in use by drop pods" )
	printl( " " + visibleCount + " are visible to enemies" )
	printl( " " + occupiedCount + " are occupied" )
}


function OnInfoIntermissionSpawn( ent )
{
	printt( "call OnInfoIntermissionSpawn" )

	local gametype = "0"
	if ( ent.HasKey( "GameType" ) )
		gametype = ent.Get( "GameType" ).tolower()
	// because the string table in code is case insensitive the getting the gametype "refuel" returns a uppercase string "REFUEL"

	printt( "game type: ",gametype )
	printt( "ent: ", ent)
	local team = ent.GetTeam()

	if ( !( gametype in level.viewPointData ) )
		level.viewPointData[ gametype ] <- {}

	if ( !( team in  level.viewPointData[ gametype ] ) )
		level.viewPointData[ gametype ][ team ] <- [ ent ]
	else
		level.viewPointData[ gametype ][ team ].append( ent )
}


/**** Spawn Debug stuff ****/

function RecordSpawnData( player )
{

	if ( !IsHighPerfDevServer() )
		return

//	printt( "RecordSpawnData" )

	local spawnData = {}
	spawnData.player <- player.GetPlayerName()
	spawnData.time <- Time()
	spawnData.locationData <- LocationData( player.GetTeam() )
	spawnData.playerTeam <- player.GetTeam()
	spawnData.titanSpawn <- ShouldSpawnAsTitan( player )
	spawnData.spawnpointData <- []
	spawnData.map <- GetMapName()

	local frontline = GetCurrentFrontline()
	if ( frontline )
	{
		spawnData.frontlineCenter <- frontline.frontlineCenter
		spawnData.frontlineVector <- frontline.frontlineVector
		spawnData.combarDirIMC <- GetTeamCombatDir( frontline, TEAM_IMC )
	}

	level.spawnData.append( spawnData )

	return ( level.spawnData.len() - 1 )
}

function ResetSpawnData( index )
{
	if ( !IsHighPerfDevServer() || !IsSpawnDataIndexValid( index ) )
		return

	local spawnData = level.spawnData[ index ]
	spawnData.spawnpointData.clear()

	if ( "pickedSpawnpoint" in spawnData )
		spawnData.pickedSpawnpoint = null
	else
		spawnData.pickedSpawnpoint <- null

	if ( "rating" in spawnData )
		spawnData.rating = 0
	else
		spawnData.rating <- 0
}


function StoreSpawnData( spawnpoint, index )
{
	if ( !IsHighPerfDevServer() || !IsSpawnDataIndexValid( index ) )
		return

	local spawnData = level.spawnData[ index ]
	if ( !spawnpoint )
	{
		if ( "pickedSpawnpoint" in spawnData )
			spawnData.pickedSpawnpoint = null
		else
			spawnData.pickedSpawnpoint <- null

		if ( "rating" in spawnData )
			spawnData.rating = 0
		else
			spawnData.rating <- 0
		return
	}

//	if ( !( "rating" in spawnpoint.s ) )
//	{
//		printt( "No Spawnpoints in this map" )
//		return
//	}

	if ( "pickedSpawnpoint" in spawnData )
		spawnData.pickedSpawnpoint = spawnpoint.GetOrigin()
	else
		spawnData.pickedSpawnpoint <- spawnpoint.GetOrigin()

	if ( "rating" in spawnData )
		spawnData.rating = 123.321
	else
		spawnData.rating <- 123.321
//	spawnpoint.s.rating // code version doesn't store rating on the spawnpoint
//	we can find the correct value based on the origin if needed

//	printt( "StoreSpawnData" )
}

function PostDropSpawnData( player, index )
{
	if ( !IsHighPerfDevServer() || !IsSpawnDataIndexValid( index ) )
		return

//	printt( "PostDropSpawnData" )

	local postDropData = {}
	postDropData.index <- index
	postDropData.player <- player.GetPlayerName()
	postDropData.time <- Time()
	postDropData.locationData <- LocationData( player.GetTeam() )
	postDropData.spawnpointData <- []
	postDropData.titanSpawn <- level.spawnData[ index ].titanSpawn

	level.postDropData.append( postDropData )
}

if ( IsHighPerfDevServer() )
{
	function DumpSpawnData()
	{
		thread DumpSpawnData_Internal()
	}

	function DumpLastSpawndata()
	{
		thread DumpLastSpawndata_Internal()
	}

	function DumpLastSpawndata_Internal()
	{
		if ( !level.spawnData.len() )
			return

		printt( "*********** LAST SPAWN DATA ************" )
		printt_spamLog( "*********** LAST SPAWN DATA ************" )
		local lastIndex = level.spawnData.len() - 1
		waitthread DumpData( level.spawnData[ lastIndex ] )
	}

	function DumpSpawnData_Internal()
	{
		if ( !level.spawnData.len() )
			return

		// dump the data to the console
		printt( "*********** SPAWN DATA ************" )
		printl_spamLog( "\n***********************************" )
		printl_spamLog( "*********** SPAWN DATA ************" )
		printl_spamLog( "***********************************\n" )
		printt_spamLog( "MAP: ", GetMapName() )

		SpamLog( "level.base_spawnData <- " )

		waitthread DumpData( level.spawnData )

//		SpamLog( "\nlevel.base_postDropData <- " )
//		waitthread DumpData( level.postDropData )

		printt( "*********** SPAWN DATA DONE ************" )
		printl_spamLog( "/n***********************************" )
		printl_spamLog( "***********************************" )
		printl_spamLog( "***********************************" )
	}

	function DumpData( obj, indent = 0, depth = 0, maxDepth = 5 )
	{
		if ( IsTable( obj ) )
		{
			if ( "player" in obj )
			{
				wait 0
			}

			if ( depth >= maxDepth )
			{
				printl_spamLog( "{...}" )
				return
			}

			printl_spamLog( "{" )
			foreach ( k, v in obj )
			{
				SpamLog( TableIndent( indent + 2 ) + k + " = " )
				DumpData( v, indent + 2, depth + 1, maxDepth )
			}
			printl_spamLog( TableIndent( indent ) + "}," )
		}
		else if ( IsArray( obj ) )
		{
			if ( depth >= maxDepth )
			{
				printl_spamLog( "[...]" )
				return
			}

			printl_spamLog( "[" )

			local index = 0
			foreach ( v in obj )
			{
				SpamLog( TableIndent( indent + 2 ) )
				DumpData( v, indent + 2, depth + 1, maxDepth )
				index++
				if ( ( index % 30 ) == 0 )
					wait 0
			}
			printl_spamLog( TableIndent( indent ) + "]," )
		}
		else if ( type( obj ) == "instance" && obj instanceof Vector )
		{
			printl_spamLog( "Vector( " + obj.x + ", " + obj.y + ", " + obj.z + " )," )
		}
		else if ( type( obj ) == "string" )
		{
			printl_spamLog( "\"" + obj + "\"," )
		}
		else
		{
			printl_spamLog( obj + "," )
		}
	}
}

function LocationData( team )
{
	local table = {}
	table.playerArray <- []
	table.npcArray <- []
	table.hardpointArray <- []

	local players = GetPlayerArray()
	foreach( player in players )
	{
		local playerData = {}
		playerData.name <- player.GetPlayerName()
		playerData.origin <- player.GetOrigin()
//		playerData.angles <- player.EyeAngles()
		playerData.titan <- player.IsTitan()
		playerData.team <- player.GetTeam()
		playerData.isAlive <-IsAlive( player )
		table.playerArray.append( playerData )
	}

	local NPCs = GetNPCArray()
	foreach( npc in NPCs )
	{
		local npcData = {}
		npcData.origin <- npc.GetOrigin()
		npcData.team <- npc.GetTeam()
		npcData.titan <- npc.IsTitan()
		local bossPlayer = npc.GetBossPlayer()
		npcData.bossPlayer <- ( bossPlayer != null && bossPlayer.IsPlayer() ) ? bossPlayer.GetPlayerName() : false
		if ( npcData.team != TEAM_UNASSIGNED )
			table.npcArray.append( npcData )
	}

	foreach( hardpoint in level.hardpoints )
	{
		local hardpointData = {}
		hardpointData.origin <- hardpoint.GetOrigin()
		hardpointData.team <- hardpoint.GetTeam()
		table.hardpointArray.append( hardpointData )
	}

	return table
}

function DisplaySpawnData()
{
	FlagWait( "DisplaySpawnData" )

	disable_npcs()

	if ( !("_spawnData" in level) )
		return

	local player = GetPlayerArray()[0]
	local postDrop = false


	if ( !( "spawnDataIndex" in level ) )
		level.spawnDataIndex <- 0
	level.spawnDataIndex = 0

	while( true )
	{
		local package = level._spawnData[ level.spawnDataIndex ]
		ShowPlayerData( package, postDrop, level.spawnDataIndex )
		ShowHardpointData( package )
		ShowNPCData( package, postDrop, level.spawnDataIndex )
		ShowSpawnPointData( package )
		ShowInfo( package, level.spawnDataIndex )
		ShowFrontline( package )
		ShowSpawnpointInfo( package )

		postDrop = false

		if ( ButtonPressed( player, "crouch" ) )
		{
			level.spawnDataIndex++
			if ( level.spawnDataIndex >= level._spawnData.len() )
				level.spawnDataIndex = 0
			printt( "level.spawnDataIndex = " + level.spawnDataIndex )
			wait 0.5
		}

		if ( ButtonPressed( player, "useandreload" ) )
		{
			level.spawnDataIndex--
			if ( level.spawnDataIndex < 0 )
				level.spawnDataIndex = ( level._spawnData.len() - 1 )
			printt( "level.spawnDataIndex = " + level.spawnDataIndex )
			wait 0.5
		}

		if ( ButtonPressed( player, "offhand1" ) )
		{
			postDrop = true
		}

		if ( ButtonPressed( player, "offhand2" ) )
		{
			printt( "****************************************" )
			PrintTable( package )
			printt( "****************************************" )
			wait 0.5
		}

		wait 0
	}
}

function SetSpawnDataIndex( index )
{
	if ( "spawnDataIndex" in level )
		level.spawnDataIndex = index
}


function ShowPlayerData( package, postDrop, index )
{
	local playerTeam = package.playerTeam

	local playerArray = package.locationData.playerArray
	if ( postDrop )
	{
		foreach( postDropPackage in level._postDropData )
		{
			if ( postDropPackage.index == index )
			{
				playerArray = postDropPackage.locationData.playerArray
				break
			}
		}
	}

	foreach( playerData in playerArray )
	{
		local color = [ 50, 100, 200, 150 ]
		if ( playerData.team != playerTeam )
			color = [ 200, 50, 50, 150 ]
		if ( !playerData.isAlive )
			color = [ 250, 250, 250, 250 ]

		local boxSize1 = Vector(-48,-48,0)
		local boxSize2 = Vector(48,48,196)
		if ( !playerData.titan )
		{
			boxSize1 = Vector(-16,-16,0)
			boxSize2 = Vector(16,16,72)
		}

		if ( postDrop )
		{
			for( local i = 0; i<3; i++ )
			{
				color[i] = color[i] * 0.75
			}
		}

		DebugDrawLine( playerData.origin, playerData.origin + Vector( 0,0,boxSize2.z ), color[0], color[1], color[2], true, 0.15 )
		DebugDrawBox( playerData.origin, boxSize1, boxSize2, color[0], color[1], color[2], color[3], 0.15 )
		local name = playerData.name.slice( 0, 5 )
		if ( playerData.name != name )
			name += "..."
		DebugDrawText( playerData.origin + Vector(0,0,20), name, true, 0.15 )
	}
}

function ShowHardpointData( package )
{
	local playerTeam = package.playerTeam

	foreach( hardpointData in package.locationData.hardpointArray )
	{
		local color = [ 50, 100, 200, 5 ]
		if ( hardpointData.team != playerTeam )
			color = [ 200, 50, 50, 5 ]
		if ( hardpointData.team == TEAM_UNASSIGNED )
			color = [ 50, 50, 50, 100 ]

		DebugDrawBox( hardpointData.origin, Vector(-256,-256,0), Vector(265,256,64), color[0], color[1], color[2], color[3], 0.15 )
	}
}

function ShowNPCData( package, postDrop, index )
{
	local playerTeam = package.playerTeam

	local npcArray = package.locationData.npcArray
	if ( postDrop )
	{
		foreach( postDropPackage in level._postDropData )
		{
			if ( postDropPackage.index == index )
			{
				npcArray = postDropPackage.locationData.npcArray
				break
			}
		}
	}

	foreach( npcData in npcArray )
	{
		// don't show marvins etc.
		if ( npcData.team != TEAM_IMC && npcData.team != TEAM_MILITIA )
			continue

		local color = [ 10, 60, 125, 150 ]
		if ( npcData.team != playerTeam )
			color = [ 100, 10, 10, 150 ]

		if ( postDrop )
		{
			for( local i = 0; i<3; i++ )
			{
				color[i] = color[i] * 0.75
			}
		}

		if ( "titan" in npcData && npcData.titan )
		{
			DebugDrawLine( npcData.origin, npcData.origin + Vector( 0,0,32 ), color[0], color[1], color[2], true, 0.15 )
			DebugDrawBox( npcData.origin, Vector(-48,-48,0), Vector(48,48,196), color[0], color[1], color[2], color[3], 0.15 )
			if ( "bossPlayer" in npcData && npcData.bossPlayer )
				DebugDrawText( npcData.origin + Vector( 0,0,196 ), "NPC: " + npcData.bossPlayer.slice( 0, 5 ), true, 0.15 )
		}
		else
		{
			DebugDrawLine( npcData.origin, npcData.origin + Vector( 0,0,32 ), color[0], color[1], color[2], true, 0.15 )
			DebugDrawBox( npcData.origin, Vector(-16,-16,0), Vector(16,16,32), color[0], color[1], color[2], color[3], 0.15 )
		}
	}
}

function ShowSpawnPointData( package )
{
	local pickedSpawnpoint = package.pickedSpawnpoint

	local titanSpawn = false
	if ( "titanSpawn" in package )
		titanSpawn = package.titanSpawn

	local boxSize1 = Vector(-16,-16,0)
	local boxSize2 = Vector(16,16,72)
	if ( titanSpawn )
	{
		boxSize1 = Vector(-64,-64,0)
		boxSize2 = Vector(64,64,240)
	}

	local rating = format( "%2.2f", package.rating )

	DrawStar( pickedSpawnpoint + Vector( 0,0,96 ), 48, 0.1, true )
	DebugDrawBox( pickedSpawnpoint, boxSize1, boxSize2, 0, 250, 250, 250, 0.15 )
	DebugDrawText( pickedSpawnpoint + Vector( 0,0,boxSize2.z ), rating, true, 0.15 )

	foreach( spawnpointData in package.spawnpointData )
	{
		if ( VectorCompare( spawnpointData.origin, pickedSpawnpoint ) )
		{
			if ( !spawnpointData.isValid )
			{
				DebugDrawBox( spawnpointData.origin + Vector( 0,0,boxSize2.z ), boxSize1, Vector( boxSize2.x, boxSize2.y, 8 ), 255, 0, 0, 255, 0.15 )
			}
			// check if valid
			continue
		}

		rating = spawnpointData.rating
		local r = GraphCapped( rating, -5, 2, 50, 255 )

		local color = [ 50, r, 50, r ]

		rating = format( "%2.2f", spawnpointData.rating )
		DebugDrawLine( spawnpointData.origin, spawnpointData.origin + Vector( 0,0,boxSize2.z ), color[0], color[1], color[2], true, 0.15 )
		DebugDrawBox( spawnpointData.origin, boxSize1, boxSize2, color[0], color[1], color[2], color[3], 0.15 )
		DebugDrawText( spawnpointData.origin + Vector( 0,0,boxSize2.z ), rating, true, 0.15 )

		if ( !spawnpointData.isValid )
		{
			DebugDrawBox( spawnpointData.origin + Vector( 0,0,boxSize2.z ), boxSize1, Vector( boxSize2.x, boxSize2.y, 8 ), 255, 0, 0, 255, 0.15 )
			DebugDrawText( spawnpointData.origin + Vector( 0,0,boxSize2.z - 100 ), spawnpointData.reason.tostring(), true, 0.15 )
		}
	}
}

function ShowInfo( package, index )
{
	local players = GetPlayerArray()
	local localPlayer
	if ( players.len() )
		localPlayer = GetPlayerArray()[0]
	else
		return

	local velocity  = localPlayer.GetVelocity()
	if ( abs( velocity.x + velocity.y + velocity.z ) > 50 )
		return

	local eyeAngles = localPlayer.EyeAngles()
	local forward = eyeAngles.AnglesToForward()
	local right = eyeAngles.AnglesToRight()
	local up = eyeAngles.AnglesToUp()
	local line1 = localPlayer.EyePosition() + forward * 100 + right * 45 + up * 40
	local line2 = localPlayer.EyePosition() + forward * 100 + right * 45 + up * 38
	local line3 = localPlayer.EyePosition() + forward * 100 + right * 45 + up * 36
	local line4 = localPlayer.EyePosition() + forward * 100 + right * 45 + up * 34
	local line5 = localPlayer.EyePosition() + forward * 100 + right * 45 + up * 32
	local line6 = localPlayer.EyePosition() + forward * 100 + right * 45 + up * 30
	local line7 = localPlayer.EyePosition() + forward * 100 + right * 45 + up * 28
	local line8 = localPlayer.EyePosition() + forward * 100 + right * 45 + up * 26
	local line9 = localPlayer.EyePosition() + forward * 100 + right * 45 + up * 24
	local line10 = localPlayer.EyePosition() + forward * 100 + right * 45 + up * 22

	local playerTeam = package.playerTeam
	local rating = package.rating
	local spawningPlayer = package.player
	local playerArray = package.locationData.playerArray
	local npcArray = package.locationData.npcArray
	local indexText = index + "( " + ( level._spawnData.len() - 1 ) + " )"
	local titanSpawn = "unknown"
	if ( "titanSpawn" in package )
		titanSpawn = package.titanSpawn ? "Titan" : "Pilot"

	local map = ""
	if ( "map" in package )
		map = package.map

	local team = level._spawnData[ index ].playerTeam
	local otherTeam = team == TEAM_IMC ? TEAM_MILITIA : TEAM_IMC

	local closestEnemy = DebugDistToClosest( level._spawnData[ index ], team )
	local closestFriendly = DebugDistToClosest( level._spawnData[ index ], otherTeam )

	DebugDrawText( line1, "Current Index:     " + indexText, true, 0.15 )
	DebugDrawText( line2, "spawnpoint rating: " + rating, true, 0.15 )
	DebugDrawText( line3, "Spawning player:   " + spawningPlayer, false, 0.15 )
	DebugDrawText( line4, "Number of players: " + playerArray.len(), true, 0.15 )
	DebugDrawText( line5, "Number of NPC:     " + npcArray.len(), true, 0.15 )
	DebugDrawText( line6, "Timestamp:         " + package.time, true, 0.15 )
	DebugDrawText( line7, "Spawning as:       " + titanSpawn, true, 0.15 )
	DebugDrawText( line8, "Closest Enemy:     " + closestEnemy, true, 0.15 )
	DebugDrawText( line9, "Closest Friendly:  " + closestFriendly, true, 0.15 )
	DebugDrawText( line10, "Map:               " + map, true, 0.15 )
	// draw
}


function ShowSpawnpointInfo( package )
{
	local players = GetPlayerArray()
	local localPlayer
	if ( players.len() )
		localPlayer = GetPlayerArray()[0]
	else
		return

	local viewVector = localPlayer.GetViewVector()
	local eyePos = localPlayer.EyePosition()
	local selected = null

	foreach( spawnpoint in package.spawnpointData )
	{
		local vector = spawnpoint.origin - eyePos
		vector.Norm()
		local dot = viewVector.Dot( vector )
		if ( dot < 0.999 )
			continue
		selected = spawnpoint
		break
	}

	if ( !selected )
		return

	local eyeAngles = localPlayer.EyeAngles()
	local forward = eyeAngles.AnglesToForward()
	local right = eyeAngles.AnglesToRight()
	local up = eyeAngles.AnglesToUp()

	local index = 0
	foreach ( key, value in selected )
	{
		local pos = localPlayer.EyePosition() + forward * 100 + right * 45 + up * ( 15 - ( index * 2 ) )
		local label = key + ":" + padding( 10 - key.len() )

		if ( key.len() < 4 && key != "flr" && key != "lsr" )
			continue

		if ( ( type( value ) == "float" || type( value ) == "integer" ) && key != "rating" )
			value = format( "%2.2f", value )

		DebugDrawText( pos, label + value, true, 0.15 )

		index++
	}
}

function padding( width )
{
	local padding = ""
	for( local i = 0; i < width; i++ )
		padding += " "
	return padding
}

function ShowFrontline( package )
{
	if ( !( "frontlineCenter" in package ) )
		return

	local center = package.frontlineCenter
	local vector = package.frontlineVector

	local team
	local combatDir = Vector( 0,0,0 )
	if ( "combarDirIMC" in package )
	{
		combatDir = package.playerTeam == TEAM_IMC ? package.combarDirIMC : package.combarDirIMC * -1
		team = package.playerTeam == TEAM_IMC ? "IMC" : "MIL"
	}

	DebugDrawLine( center, center + vector * 1024, 0, 0, 250, true, 0.15 )
	DebugDrawLine( center, center - vector * 1024, 64, 64, 150, true, 0.15 )
	DebugDrawLine( center, center - combatDir * 256, 200, 64, 64, true, 0.15 )
	DebugDrawText( center, team, true, 0.15 )
}

if ( IsHighPerfDevServer() )
{
	function SpawnDataDistCheck()
	{
		foreach( index, package in level._spawnData )
		{
			local baseOrigin = package.pickedSpawnpoint
			local baseTeam = package.playerTeam
			local closestEnemyDist = 100000000
			local closestFriendlyDist = 100000000
			local enemyName

			foreach( enemy in package.locationData.playerArray )
			{
				if ( enemy.team != baseTeam )
				{
					local dist = Distance( baseOrigin, enemy.origin )
					if ( dist > closestEnemyDist )
						continue
					closestEnemyDist = dist
	//				enemyName = enemy.name
				}
				else
				{
					local dist = Distance( baseOrigin, enemy.origin )
					if ( dist > closestFriendlyDist )
						continue
					closestFriendlyDist = dist
				}
			}

			printl( "index:       " + index )
			printl( "name:        " + package.player )
			printl( "rating:      " + package.rating )
			printl( "enemy dist:  " + closestEnemyDist )
			printl( "friend dist: " + closestFriendlyDist )
			printl( "\n" )
		}
	}

	function CullSpawnDataPlayers( minPlayerCount = 6 )
	{
		// remove any spawn data that doesn't reach minPlayerCount
		for( local index = 0; index < level._spawnData.len(); index++ )
		{
			local package = level._spawnData[ index ]
			local playerCount = package.locationData.playerArray.len()
			local cullPackage = true

			if ( playerCount >= minPlayerCount )
				continue

			level._spawnData.remove( index )
			index--	// don't increment
		}

		if ( level._spawnData.len() < 1 )
		{
			level._spawnData = DeepClone( level.base_spawnData )	// everything got removed so restore to base
		}
		else
		{
			level.base_spawnData = DeepClone( level._spawnData )	// culling left something so make this the new base

			if ( !( "spawnDataIndex" in level ) )
				level.spawnDataIndex <- 0
			level.spawnDataIndex = 0
		}
	}

	function CullSpawnDataKeepPlayer( playerName )
	{
		// remove any spawn data that doesn't reach minPlayerCount
		for( local index = 0; index < level._spawnData.len(); index++ )
		{
			local package = level._spawnData[ index ]

			if ( package.player == playerName )
				continue

			level._spawnData.remove( index )
			index--	// don't increment
		}

		if ( level._spawnData.len() < 1 )
		{
			level._spawnData = DeepClone( level.base_spawnData )	// everything got removed so restore to base
		}
		else
		{
			level.base_spawnData = DeepClone( level._spawnData )	// culling left something so make this the new base

			if ( !( "spawnDataIndex" in level ) )
				level.spawnDataIndex <- 0
			level.spawnDataIndex = 0
		}
	}

	function CullSpawnData( distCap = 1000, cullEnemies = true )
	{
		// remove any spawn data that doesn't have an enemy closer then dist
		for( local index = 0; index < level._spawnData.len(); index++ )
		{
			local package = level._spawnData[ index ]
			local baseOrigin = package.pickedSpawnpoint
			local baseTeam = package.playerTeam
			local cullPackage = true

			foreach( enemy in package.locationData.playerArray )
			{
				local sameTeam = ( enemy.team == baseTeam )
				if ( sameTeam == cullEnemies )
					continue

				local dist = Distance( baseOrigin, enemy.origin )
				if ( cullEnemies )
				{	// culling enemies
					if ( dist > distCap || !enemy.isAlive )
						continue
					// an enemy was too close we need to keep this package.
					cullPackage = false
					break
				}
				else
				{	// culling friendlies
					if ( dist < distCap )
					{	// cull when a friendly is close enough, we don't care about this package
						cullPackage = true
						break
					}
					cullPackage = false
				}
			}

			if ( cullPackage )
			{
				// remove the data from level._spawnData
				level._spawnData.remove( index )
				index--	// don't increment
			}
		}

		if ( level._spawnData.len() < 1 )
		{
			level._spawnData = DeepClone( level.base_spawnData )	// everything got removed so restore to base
		}
		else
		{
			level.base_spawnData = DeepClone( level._spawnData )	// culling left something so make this the new base

			if ( !( "spawnDataIndex" in level ) )
				level.spawnDataIndex <- 0
			level.spawnDataIndex = 0
		}
	}

	function CullTitanPlayerData( cullTitans = true )
	{
		// remove any spawn data that isn't for a titan or player
		for( local index = 0; index < level._spawnData.len(); index++ )
		{
			local package = level._spawnData[ index ]

			if ( package.titanSpawn != cullTitans )
			{
				// remove the data from level._spawnData
				level._spawnData.remove( index )
				index--	// don't increment
			}
		}

		if ( level._spawnData.len() < 1 )
			level._spawnData = DeepClone( level.base_spawnData )	// everything got removed so restore to base
		else
			level.base_spawnData = DeepClone( level._spawnData )	// culling left something so make this the new base

	}

	function CullNoPetData( havePet = true )
	{
		// remove any spawn data where the player doesn't have a pet titan
		for( local index = 0; index < level._spawnData.len(); index++ )
		{
			local package = level._spawnData[ index ]
			local npcArray = package.locationData.npcArray
			local bossPlayer = package.player
			local cullPackage = true

			foreach ( npc in npcArray )
			{
				if ( npc.bossPlayer == bossPlayer && npc.titan )
					cullPackage = false
			}

			if ( cullPackage )
			{
				// remove the data from level._spawnData
				level._spawnData.remove( index )
				index--	// don't increment
			}
		}

		// replace the data
		if ( level._spawnData.len() < 1 )
			level._spawnData = DeepClone( level.base_spawnData )	// everything got removed so restore to base
		else
			level.base_spawnData = DeepClone( level._spawnData )	// culling left something so make this the new base

	}

	function RestoreSpawnData()
	{
		level._spawnData = DeepClone( level.base_spawnData )
	}

	function RecalculateSpawnDataComplete()
	{
		foreach( dataIndex, package in level.base_spawnData )
			RecalculateSpawnData( dataIndex )
	}

	function RecalculateSpawnData( dataIndex = null )
	{
		if ( !dataIndex )
			dataIndex = level.spawnDataIndex

		local package = level.base_spawnData[ dataIndex ]
		local newSpawnpointOrigin = package.pickedSpawnpoint
		local bestRating = -1000
		local foundSpawnpoint = false

		foreach( index, spawnpoint in package.spawnpointData )
		{
			local origin = spawnpoint.origin
			local result = ReRateSpawnpoint( package, spawnpoint )

			// don't change frontline invalidated spawnpoints
	//		if ( level._spawnData[ dataIndex ].spawnpointData[index].rating > -100 )
				level._spawnData[ dataIndex ].spawnpointData[index] = result

			if ( result.rating > bestRating && result.isValid )
			{
				newSpawnpointOrigin = origin
				bestRating = result.rating
				foundSpawnpoint = true
			}
		}

		if ( !foundSpawnpoint )
		{
			// if no valid spawns pick the best of the invalid ones
			foreach( index, spawnpoint in level._spawnData[ dataIndex ].spawnpointData )
			{
				if ( spawnpoint.rating > bestRating )
				{
					newSpawnpointOrigin = spawnpoint.origin
					bestRating = spawnpoint.rating
				}
			}
		}

		level._spawnData[ dataIndex ].pickedSpawnpoint = newSpawnpointOrigin
		level._spawnData[ dataIndex ].rating = bestRating
	}

	function ReRateSpawnpoint( package, spawnpoint )
	{
		local team = package.playerTeam
		local origin = spawnpoint.origin

		local e = {}
		e.titanFriendlyRating <- ScriptNearbyAllyScore( origin, package,	0,		1536, "titan" )
		e.npcFriendlyRating <- ScriptNearbyAllyScore( origin, package,		512,	1024, "npc" )
		e.pilotFriendlyRating <- ScriptNearbyAllyScore( origin, package,	0,		1536, "pilot" )

		e.titanEnemyRating <- ScriptNearbyEnemyScore( origin, package,		0,		2048, "titan" )
		e.npcEnemyRating <- ScriptNearbyEnemyScore( origin, package,		512,	1024, "npc" )
		e.pilotEnemyRating <- ScriptNearbyEnemyScore( origin, package,		0,		2048, "pilot" )

		e.petTitanRating <- 0

		local result = {}
		result.tfr	<- e.titanFriendlyRating
		result.pfr	<- e.pilotFriendlyRating
		result.nfr	<- e.npcFriendlyRating
		result.hpr	<- 0
		result.flr	<- 0
		result.ter	<- e.titanEnemyRating
		result.per	<- e.pilotEnemyRating
		result.ner	<- e.npcEnemyRating
		result.sfr	<- 0
		result.ptr	<- 0

		local petTitanOrigin = ReRatePetTitanOrigin( package )
		if ( petTitanOrigin )
		{
			local distSqr = Distance( petTitanOrigin, spawnpoint.origin )
	//		local distSqr = DistanceSqr( petTitanOrigin, spawnpoint.origin )

			local nearDistSqr = 0
			local farDistSqr = 5000
	//		local farDistSqr = 5000 * 5000

			e.petTitanRating = GraphCapped( distSqr, nearDistSqr, farDistSqr, 1, 0 )

			result.ptr = e.petTitanRating
		}

		if ( e.petTitanRating > 0.0  )
		{
			// if we have a pet rating lower the influence of some other ratings
			e.titanFriendlyRating *= 0.25
			e.pilotFriendlyRating *= 0.25
			e.npcFriendlyRating *= 0.25

			e.titanEnemyRating *= 0.5
			e.pilotEnemyRating *= 0.5
			e.npcEnemyRating *= 0.5
		}

		ApplySpawnpointRatingPetTitan( e )
		ApplySpawnpointRating( e )	// uses the same multipliers as the real game

		result.tfrm	<- e.titanFriendlyRating
		result.pfrm	<- e.pilotFriendlyRating
		result.nfrm	<- e.npcFriendlyRating
		result.hprm	<- 0
		result.flrm <- 0
		result.term	<- e.titanEnemyRating
		result.perm	<- e.pilotEnemyRating
		result.nerm	<- e.npcEnemyRating
		result.sfrm	<- 0
		result.ptrm	<- e.petTitanRating

		if ( "flr" in spawnpoint )
		{
			local frontlineRatingBase = spawnpoint.flr
			local frontlineRating

			if ( frontlineRatingBase > 0 )
			{
				// increase rating up to 2048 then back dowan to 0 by 4069 then decrease if further away
				frontlineRating = frontlineRatingBase > 1.0 ? 2.0 - frontlineRatingBase : frontlineRatingBase
			}
			else
			{
				// cap negative rating at -4.0
				frontlineRating = frontlineRatingBase < 0.0 ? max( frontlineRatingBase, -2.0 ): frontlineRatingBase
				frontlineRating *= 2.0
			}

			// if we have a pet rating, ignore frontline rating for this spawnpoint
			if ( e.petTitanRating > 0.0 )
				frontlineRating = frontlineRating > 0 ? frontlineRating * 0.25 : 0.0

			result.flr = frontlineRatingBase
			result.flrm	= frontlineRating * 1.0

		}
		if ( "hprm" in spawnpoint )
		{
			local hpr = spawnpoint.hpr
			result.hpr = hpr

			// if we have a pet rating, lower negative hardpoints ratings for this spawnpoint
			if ( e.petTitanRating > 0.0 && hpr > -3.5 )
				hpr = hpr > 0 ? hpr : hpr * 0.25

			result.hprm	= hpr
			// ApplySpawnpointRatingHardpoints( e )
		}
		if ( "sfr" in spawnpoint )
		{
			result.sfr = spawnpoint.sfr
			result.sfrm = spawnpoint.sfrm
		}


		local friendlyScore = result.tfrm + result.pfrm + result.nfrm + result.ptrm
		local enemyScore = result.term + result.perm + result.nerm

		result.rating	<- friendlyScore + enemyScore + result.flrm + result.hprm - result.sfrm
		result.isValid	<- spawnpoint.isValid
		if ( "reason" in spawnpoint )
			result.reason 	<- spawnpoint.reason
		result.origin	<- spawnpoint.origin

		return result
	}

	function ReRatePetTitanOrigin( package )
	{
		local player = package.player

		foreach( npc in package.locationData.npcArray )
		{
			if ( npc.bossPlayer == player )
				return npc.origin
		}

		return false
	}

	function DeepClone( data )
	{
		if ( type( data ) == "table" )
		{
			local newTable = {}
			foreach( key, value in data )
			{
				newTable[ key ] <- DeepClone( value )
			}
			return newTable
		}
		else if ( type( data ) == "array" )
		{
			local newArray = []
			for( local i = 0; i < data.len(); i++ )
			{
				newArray.append( DeepClone( data[ i ] ) )
			}
			return newArray
		}
		else
		{
			return data
		}
	}

		// special version of IsSpawnpointValid for spawn data collection. It returns the reason why a spawn was invalid.
	function SpawnDataIsSpawnpointInvalid( spawnpoint, team )
	{
		// CodeCallback_RateSpawnpoint sometimes causes this function to be called with spawnpoints that doesn't have .s.inUse
		if ( !( "inUse" in spawnpoint.s ) )
			return "invalid"

		// check if drop pod is en route to this spawnpoint
		if ( spawnpoint.s.inUse )
		{
			//printt( spawnpoint + ": inUse" )
			return "inUse";
		}

		// ensure spawnpoint is not occupied (i.e. would spawn inside another player or object )
		if ( spawnpoint.IsOccupied() )
		{
			//printt( spawnpoint + ": IsOccupied" )
			return "Occupied";
		}

		if ( IsSpawnpointVisibleToTurret( spawnpoint, team ) )
		{
			return "Visible to turret"
		}

		if ( IsSpawnpointNearGrenade( spawnpoint, team ) )
		{
			return "Near Grenade"
		}

		if ( !( "ignoreVisible" in spawnpoint.s ) && IsSpawnpointVisibleToOpponents( spawnpoint, team ) )
		{
			//printt( spawnpoint + ": IsVisibleToEnemies" )
			return "Visible"
		}

		if ( IsSpawnpointInNoSpawnArea( spawnpoint, team ) )
		{
			return "No Spawn Area"
		}

		return 0
	}
}

function DebugDistToClosest( entry, team )
{
	local spawnOrigin = entry.pickedSpawnpoint
	local enemyArray = entry.locationData.playerArray
	local shortest = 1000000
	local name = ""
	foreach( enemyData in enemyArray )
	{
		if ( !enemyData.isAlive || enemyData.team == team )
			continue
		local dist = Distance( enemyData.origin, spawnOrigin )
		if ( dist < shortest )
		{
			shortest = dist
			name = enemyData.name
		}
	}

	return shortest + " - " + name
}


function DebugCheckSpawnpointVsEnemies( player, spawnpoint, team )
{
	local alertDistSqr = 1000 * 1000
	local origin = spawnpoint.GetOrigin()
	local otherTeam = team == TEAM_IMC ? TEAM_MILITIA : TEAM_IMC

	local enemyArray = GetPlayerArrayOfTeam( otherTeam )
	foreach ( enemy in enemyArray )
	{
		if ( !IsAlive( enemy ) )
			continue

		local dist = DistanceSqr( enemy.GetOrigin(), origin )
		if ( dist < alertDistSqr )
			NotifyClientOfBadSpawn( player, "SpawnIssueDistance" )
	}
}

function NotifyClientOfBadSpawn( player, conversation )
{
	return

	DumpLastSpawndata()
	// hud message here if needed
}

function DebugCycleSpawns( titan = false )
{
	printt( "DebugCycleSpawns( titan = " + titan + " )" )
	printt( "****************" )
	DumpStack( 2 )
	printt( "****************" )

	file.cycleSpawns = true
	file.cycleSpawnIndex <- 0

	disable_npcs()

	if ( titan )
	{
		file.cycleSpawnArray <- GetEntArrayByClass_Expensive( "info_spawnpoint_titan_start" )
		file.cycleSpawnArray.extend( SpawnPoints_GetTitan() )
		printt( "Number of Titan spawns:", file.cycleSpawnArray.len() )
	}
	else
	{
		file.cycleSpawnArray <- GetEntArrayByClass_Expensive( "info_spawnpoint_human_start" )
		file.cycleSpawnArray.extend( SpawnPoints_GetPilot() )
		printt( "Number of Pilot spawns:", file.cycleSpawnArray.len() )
	}
}

function SwapSpawnpointTeams()
{
	foreach ( spawnPoint in level.allSpawnpoints )
	{
		// TODO: figure out why these are sometimes invalid
		if ( !IsValid( spawnPoint ) )
			continue

		local spawnPointTeam = spawnPoint.GetTeam()

		if ( spawnPointTeam == TEAM_IMC )
			spawnPoint.SetTeam( TEAM_MILITIA )
		else if ( spawnPointTeam == TEAM_MILITIA )
			spawnPoint.SetTeam( TEAM_IMC )
	}
}