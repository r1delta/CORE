// Survival: the start. Each survivor team rides a drop pod of its own down to where it starts, as the IMC do in Demeter's
// intro (mp/mp_o2_introimc.nut), without the launch from the ship: the pod is a cinematic ref (mp/_cinematic.nut) with
// a seat for each survivor of the team ("dpSurvival", mp/_cinematic_anims.nut), its events run by RunCinematicDropship
// (mp/_goblin_dropship.nut). The pods hold high in the sky over their landing points while the survivors are put in
// them, drop together, and the survivors leave them as the match starts.
// A pod lands on a drop pod spawn point: in the team's point of interest on a map that lists them
// (Survival_AssignStartPOI), else the one farthest from the other teams' pods. A survivor with no seat (no free drop pod
// spawn point, or he came too late for one) spawns on the ground as before.

const SURVIVAL_DROPPOD_STYLE = "dpSurvival"
const SURVIVAL_DROPPOD_HOLD_ANIM = "dp_droppod_idle"
const SURVIVAL_DROPPOD_DROP_ANIM = "dp_O2_IMC_hotdrop"	// from high in the sky, at an angle, to the ground: Demeter's
const SURVIVAL_DROPPOD_LAND_ANIM = "dp_droppod_drop"		// the door opens
const SURVIVAL_DROPPOD_HOLD_TIME = 5.0			// from the start of the prematch to the drop: TryAddPlayerToCinematic fades the
												// riders in from black over 4 seconds
const SURVIVAL_DROPPOD_EXIT_TIME = 5.2			// the longest exit of a survivor (pt_droppod_exit_back_L)
const SURVIVAL_DROPPOD_START_MARGIN = 1.5		// the match starts this long after the last exit: the seats go a second before
const SURVIVAL_DROPPOD_SPACING = 512			// between two pods' landing points
const SURVIVAL_DROPPOD_CLEANUP_DELAY = 10.0		// the pod dissolves this long after the survivors are out

function SurvivalDropPod_Init()
{
	level.survivalDropPods <- {}			// team -> its pod
	level.survivalDropPodLandings <- []		// the pods' landing points
	level.survivalDropPodDrop <- null		// { yaw, duration } of SURVIVAL_DROPPOD_DROP_ANIM's last frame, found once

	FlagInit( "SurvivalDropPodsDrop" )

	// the cinematic is responsible for the start spawn (mp/_base_gametype, mp/_gamestate)
	FlagSet( "CinematicIntro" )

	AddCallback_GameStateEnter( eGameState.Prematch, SurvivalDropPod_Prematch )
	AddCallback_GameStateEnter( eGameState.Playing, SurvivalDropPod_Playing )
	AddCallback_OnClientConnected( SurvivalDropPod_OnClientConnected )
}

// The game state callbacks run before the prematch itself starts (mp/_gamestate SetGameState): the pods and their seats
// are there before TryAddPlayerToCinematic looks for a seat, at the end of the frame the match is ready to start.
function SurvivalDropPod_Prematch()
{
	foreach ( team, _ in SurvivalDropPod_TeamsWithPlayers() )
		SurvivalDropPod_Create( team )

	thread SurvivalDropPod_Start()
}

function SurvivalDropPod_TeamsWithPlayers()
{
	local teams = {}
	foreach ( player in GetPlayerArray() )
	{
		if ( IsSurvivalTeam( player.GetTeam() ) )
			teams[ player.GetTeam() ] <- true
	}
	return teams
}

function SurvivalDropPod_Start()
{
	FlagWait( "ReadyToStartMatch" )
	WaitEndFrame()	// after SetPrematchStartTime, which starts a match without a cinematic intro 3 seconds later

	// without a pod everyone starts on the ground, 3 seconds later as before
	if ( level.survivalDropPods.len() )
		level.nv.gameStartTime = Time() + SURVIVAL_DROPPOD_HOLD_TIME + SurvivalDropPod_GetDrop().duration + SURVIVAL_DROPPOD_EXIT_TIME + SURVIVAL_DROPPOD_START_MARGIN

	wait SURVIVAL_DROPPOD_HOLD_TIME
	FlagSet( "SurvivalDropPodsDrop" )
}

function SurvivalDropPod_Playing()
{
	FlagSet( "IntroDone" )	// TryGameModeAnnouncement waits for it with a cinematic intro
}

// A player who joins before the match starts: during the prematch his team gets a pod if it has none, the other teams have
// theirs and there is still time for one. He spawns on the ground if TryAddPlayerToCinematic finds no seat for him.
function SurvivalDropPod_OnClientConnected( player )
{
	if ( GetGameState() > eGameState.Prematch )
		return

	local team = player.GetTeam()
	if ( GetGameState() == eGameState.Prematch && IsSurvivalTeam( team ) && level.survivalDropPods.len() && !( team in level.survivalDropPods ) )
	{
		// before the drop it drops with the others; after, by itself, if it lands in time
		local timeLeft = level.nv.gameStartTime - Time()
		if ( !Flag( "SurvivalDropPodsDrop" ) || timeLeft > SurvivalDropPod_GetDrop().duration + SURVIVAL_DROPPOD_EXIT_TIME + SURVIVAL_DROPPOD_START_MARGIN )
			SurvivalDropPod_Create( team )
	}

	thread SurvivalDropPod_SpawnWithoutSeat( player )
}

function SurvivalDropPod_SpawnWithoutSeat( player )
{
	player.EndSignal( "Disconnected" )

	FlagWait( "ReadyToStartMatch" )
	WaitEndFrame()	// TryAddPlayerToCinematic takes a seat now
	WaitFrame()

	if ( IsAlive( player ) || IsPlayerInCinematic( player ) || IsValid( player.isSpawning ) )
		return

	DecideRespawnPlayer( player )

	// held still until the match starts, as without a cinematic intro (mp/_gamestate GameStateControlCheck)
	if ( IsAlive( player ) && GetGameState() == eGameState.Prematch )
		player.FreezeControlsOnServer( false )
}

// the yaw of the last frame of the drop, from the ref of the animation, and how long the drop takes
function SurvivalDropPod_GetDrop()
{
	if ( level.survivalDropPodDrop == null )
	{
		local dummy = CreatePropDynamic( DROPPOD_MODEL, Vector( 0, 0, 0 ), Vector( 0, 0, 0 ) )
		dummy.Hide()
		local duration = dummy.GetSequenceDuration( SURVIVAL_DROPPOD_DROP_ANIM )
		local last = dummy.Anim_GetAttachmentAtTime( SURVIVAL_DROPPOD_DROP_ANIM, "ATTACH", duration )
		dummy.Destroy()
		level.survivalDropPodDrop = { yaw = last.angle.y, duration = duration }
	}
	return level.survivalDropPodDrop
}

function SurvivalDropPod_Create( team )
{
	local spawnpoint = SurvivalDropPod_FindLanding( team )
	if ( spawnpoint == null )
	{
		printt( "Survival: no drop pod spawn point for team " + team + ", it starts on the ground" )
		return
	}

	local landOrigin = spawnpoint.GetOrigin()
	local landYaw = spawnpoint.GetAngles().y
	local dropYaw = landYaw - SurvivalDropPod_GetDrop().yaw	// the drop ends facing the spawn point's way

	// where the drop starts: the pod holds there until all the pods drop
	local dummy = CreatePropDynamic( DROPPOD_MODEL, landOrigin, Vector( 0, dropYaw, 0 ) )
	dummy.Hide()
	local start = dummy.Anim_GetAttachmentAtTime( SURVIVAL_DROPPOD_DROP_ANIM, "ATTACH", 0.0 )
	dummy.Destroy()

	local create = CreateCinematicRef()
	create.origin = start.position
	create.angles = start.angle
	create.team = team
	create.count = level.survivalTeamSize
	create.style = SURVIVAL_DROPPOD_STYLE

	local hold = CreateCinematicEvent()
	hold.origin = start.position
	hold.angles = start.angle
	hold.anim = SURVIVAL_DROPPOD_HOLD_ANIM
	hold.teleport = true
	Event_AddFlagWaitToEnd( hold, "SurvivalDropPodsDrop" )
	Event_AddAnimStartFunc( hold, SurvivalDropPod_RenderWithViewModels )

	local drop = CreateCinematicEvent()
	drop.origin = landOrigin
	drop.yaw = dropYaw
	drop.anim = SURVIVAL_DROPPOD_DROP_ANIM
	drop.teleport = true
	Event_AddAnimStartFunc( drop, SurvivalDropPod_Drop )

	local land = CreateCinematicEvent()
	land.origin = landOrigin
	land.yaw = landYaw
	land.anim = SURVIVAL_DROPPOD_LAND_ANIM
	Event_AddAnimStartFunc( land, SurvivalDropPod_Land )
	// the pod stays until it dissolves: RunCinematicDropship removes it when its last event ends
	local goneFlag = "SurvivalDropPodGone" + team
	FlagInit( goneFlag )
	Event_AddFlagWaitToEnd( land, goneFlag )

	// what the event functions need: RunCinematicDropship calls them from its own file, where this file's functions are
	// out of reach
	local pod = SpawnCinematicDropPod( create )
	pod.s.door <- CreateDropPodDoor( pod )
	pod.s.goneFlag <- goneFlag
	pod.s.landOrigin <- landOrigin
	pod.s.dropDuration <- SurvivalDropPod_GetDrop().duration

	spawnpoint.s.inUse = true
	level.survivalDropPods[ team ] <- pod
	level.survivalDropPodLandings.append( landOrigin )
	thread SurvivalDropPod_Run( pod, spawnpoint, [ hold, drop, land ] )

	printt( "Survival: team " + team + "'s drop pod lands at " + landOrigin + ", it holds at " + start.position )
}

function SurvivalDropPod_Run( pod, spawnpoint, events )
{
	OnThreadEnd(
		function() : ( spawnpoint )
		{
			spawnpoint.s.inUse = false
		}
	)

	FlagWait( "ReadyToStartMatch" )	// RunCinematicDropship asserts it
	waitthread RunCinematicDropship( pod, events[0], events[1], events[2] )
}

// The drop pod spawn points the team's pod may land on, best first: in the team's point of interest nearest its anchor, or
// farthest from the other pods. None nearer than SURVIVAL_DROPPOD_SPACING to another pod's landing point.
function SurvivalDropPod_FindLanding( team )
{
	local candidates = []
	foreach ( spawnpoint in SpawnPoints_GetDropPod() )
		candidates.append( spawnpoint )
	foreach ( spawnpoint in SpawnPoints_GetDropPodStart( TEAM_ANY ) )
		candidates.append( spawnpoint )

	local spacingSqr = SURVIVAL_DROPPOD_SPACING * SURVIVAL_DROPPOD_SPACING
	local free = []
	foreach ( spawnpoint in candidates )
	{
		if ( !IsSpawnpointValidDrop( spawnpoint, team ) )
			continue

		local origin = spawnpoint.GetOrigin()
		local tooClose = false
		foreach ( landing in level.survivalDropPodLandings )
		{
			if ( DistanceSqr( origin, landing ) < spacingSqr )
			{
				tooClose = true
				break
			}
		}
		if ( !tooClose )
			free.append( spawnpoint )
	}
	if ( !free.len() )
		return null

	if ( level.pointsOfInterest && ( team in level.survivalStartPOIs || Survival_AssignStartPOI( team ) ) )
	{
		local start = level.survivalStartPOIs[ team ]
		local radiusSqr = start.poi.radius * start.poi.radius
		foreach ( spawnpoint in ArrayClosest( free, start.anchor ) )
		{
			if ( Distance2DSqr( spawnpoint.GetOrigin(), start.poi.center ) <= radiusSqr )
				return spawnpoint
		}
		return null
	}

	if ( !level.survivalDropPodLandings.len() )
		return Random( free )

	local best = null
	local bestDistSqr = null
	foreach ( spawnpoint in free )
	{
		local distSqr = null
		foreach ( landing in level.survivalDropPodLandings )
		{
			local d = DistanceSqr( spawnpoint.GetOrigin(), landing )
			if ( distSqr == null || d < distSqr )
				distSqr = d
		}
		if ( bestDistSqr == null || distSqr > bestDistSqr )
		{
			best = spawnpoint
			bestDistSqr = distSqr
		}
	}
	return best
}

// As Demeter's pods (RenderDropPodWithViewModels): the riders are drawn with the view models, so the pod is too, and only
// the team sees it while it is drawn that way, until just after it lands
function SurvivalDropPod_RenderWithViewModels( pod, ref, table )
{
	pod.EndSignal( "OnDeath" )

	local door = pod.s.door
	door.SetTeam( pod.GetTeam() )
	pod.RenderWithViewModels( true )
	door.RenderWithViewModels( true )
	pod.kv.VisibilityFlags = 2	// friendlies
	door.kv.VisibilityFlags = 2

	pod.WaitSignal( "OnImpact" )
	wait 1.5

	pod.RenderWithViewModels( false )
	pod.kv.VisibilityFlags = 7	// everyone
	if ( IsValid( door ) )
	{
		door.RenderWithViewModels( false )
		door.kv.VisibilityFlags = 7
	}
}

// The shakes are Demeter's (DropPodIMCShakes): a rumble all the way down, harder for the last second, and the impact
function SurvivalDropPod_Drop( pod, ref, table )
{
	pod.EndSignal( "OnDeath" )

	local ShakeRiders = function( pod, amplitude, frequency, duration )
	{
		foreach ( slot in GetSlotsFromRef( pod ) )
		{
			if ( !IsValid( slot ) )
				continue

			local player = GetPlayerFromSlot( slot )
			if ( IsAlive( player ) && player.IsPlayer() )
				Remote.CallFunction_Replay( player, "ServerCallback_ScreenShake", amplitude, frequency, duration )
		}
	}

	EmitSoundAtPosition( pod.s.landOrigin, "spectre_drop_pod" )

	ShakeRiders( pod, 1.0, 20, pod.s.dropDuration )
	wait pod.s.dropDuration - 1.0
	ShakeRiders( pod, 5.0, 20, 1.25 )

	pod.WaitSignal( "OnImpact" )

	ShakeRiders( pod, 8.0, 25, 1.5 )
	local origin = pod.s.landOrigin
	PlayFX( HOTDROP_IMPACT_FX_TABLE, origin, pod.GetAngles() )
	CreateShake( origin, 7, 150, 2, 1500 )
	pod.NotSolid()
}

function SurvivalDropPod_Land( pod, ref, table )
{
	local goneFlag = pod.s.goneFlag

	OnThreadEnd(
		function() : ( goneFlag )
		{
			FlagSet( goneFlag )
		}
	)

	pod.EndSignal( "OnDeath" )

	wait SURVIVAL_DROPPOD_EXIT_TIME
	DefensiveFreePlayers( pod )	// anyone still in it

	wait SURVIVAL_DROPPOD_CLEANUP_DELAY
	CleanupFireteamPod( pod )
	wait 2.0
}
