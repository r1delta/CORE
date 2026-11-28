// Survival: the evac. It is called while the match is on, 10 minutes in or as soon as few survivor teams are left (on a map
// with the closing ring: when a single team is left, at the ring's center, see mp/_survival_ring.nut), and it
// ends the match: every team with a survivor on the dropship wins when it gets away, the Spectre team wins when it is
// destroyed or leaves empty. Included into the scope of mp/_evac.nut, whose functions it uses.

const SURVIVAL_EVAC_SHIP_ARRIVE_WAIT = 60.0
const SURVIVAL_EVAC_SHIP_HP = 30000			// 32767 at most
const SURVIVAL_EVAC_SHIP_SHIELD = 30000

level.survivalEvacCalled <- false		// SurvivalEvacMain has been called
level.survivalEvacRunning <- false		// and it found an evac point: its dropship decides the match

// Calls the evac EvacTimeLimit seconds into the match (null: never), or from EvacTeamCheckTime seconds on once no more
// than TeamCountLimit survivor teams have players
function SurvivalShouldRunEvac( EvacTimeLimit, EvacTeamCheckTime, TeamCountLimit )
{
	while ( true )
	{
		local GameState = GetGameState()

		// decided without an evac
		if ( GameState > eGameState.Playing )
			return

		if ( GameState == eGameState.Playing )
		{
			if ( EvacTimeLimit != null && GameTime.TimeSpentInCurrentState() > EvacTimeLimit )
			{
				thread SurvivalEvacMain()
				break
			}

			if ( GameTime.TimeSpentInCurrentState() > EvacTeamCheckTime )
			{
				local TeamCount = 0
				for ( local i = TEAM_SURVIVAL0; i < TEAM_COUNT; ++i )
				{
					if ( GetTeamPlayerCount( i ) > 0 )
						++TeamCount
				}

				if ( TeamCount < TeamCountLimit + 1 )
				{
					thread SurvivalEvacMain()
					break
				}
			}
		}

		wait 0
	}
}

function InitLevelEvac()
{
	// the dropship and its slots are the Militia's. No player is on that team: survivors of every team board, see
	// SurvivalEvacShipTriggerCheck
	Evac_SetEvacTeam( TEAM_MILITIA )

	level.dropshipArrivalWaitTime = SURVIVAL_EVAC_SHIP_ARRIVE_WAIT

	if ( level.survivalCheatOn )
	{
		level.dropshipArrivalWaitTime = 20.0
	}
}

// Called once: by SurvivalShouldRunEvac, or at the time limit on a map with the closing ring (Survival_RunEpilogueEvac)
function SurvivalEvacMain()
{
	if ( level.survivalEvacCalled )
		return
	level.survivalEvacCalled = true

	InitLevelEvac()

	local chaseTeam = TEAM_IMC

	// the map's own setup for the end of a round; some maps choose the evac point or the space node here (Corporate)
	if ( level.evacRoundEndFunc )
	{
		local callbackInfo = level.evacRoundEndFunc
		callbackInfo.func.acall( [ callbackInfo.scope ] )
	}

	local evacNode = level.evacNode

	// A map whose script sets up no evac (no Evac_AddLocation, no space node: Titanfall 2's Colony): no dropship comes.
	// The match goes on to its time limit, when every team with a living survivor wins, or until no survivor is left.
	if ( evacNode == null || level.evacSpaceNode == null )
	{
		printt( "Survival: " + GetMapName() + " has no evac point, no evac in this match" )
		return
	}

	level.survivalEvacRunning = true
	FlagSet( "Disable_SPECTRE" )	// no new AI Spectres once the evac is called

	local scriptRef = CreateEvacShipIcon( evacNode )
	level.evacShipIcon = scriptRef

	DisableTitanfallForLifetimeOfEntityNearOrigin( evacNode, evacNode.GetOrigin(), EVAC_PREVENT_TITANFALL_RADIUS )

	print_digm( "GetEvacStartDelay = " + GetEvacStartDelay() )
	wait GetEvacStartDelay()

	thread EvacShipInit( evacNode )

	thread EvacObjective( level.evacTeam )
	thread EvacVDU( level.evacTeam, chaseTeam )

	// no MonitorPlayers: it ends the evac when the evac team has no player left, and that team has none

	thread SurvivalEvacShipMain( SURVIVAL_EVAC_SHIP_HP, SURVIVAL_EVAC_SHIP_SHIELD )
}

// EvacShipTriggerCheck for the survivors of every team, until the dropship leaves or dies
function SurvivalEvacShipTriggerCheck( dropship )
{
	if ( Flag( "EvacFinished" ) )
		return

	if ( !IsAlive( dropship ) )
		return

	if ( !( "trigger" in dropship.s ) )
		return

	dropship.EndSignal( "OnDeath" )
	dropship.EndSignal( "OnDestroy" )
	FlagEnd( "EvacFinished" )

	local radiusSqr = EVAC_TRIGGER_RADIUS * EVAC_TRIGGER_RADIUS
	while ( true )
	{
		for ( local i = TEAM_SURVIVAL0; i < TEAM_COUNT; ++i )
		{
			local pilots = GetPlayerArrayOfTeam( i )
			foreach ( pilot in pilots )
			{
				if ( pilot.IsTitan() )
					continue

				if ( !ShouldLetPilotBoardDropship( pilot ) )
					continue

				local index 	= pilot.LookupAttachment( "HeadFocus" )
				local origin	= pilot.GetAttachmentOrigin( index )

				local distance = DistanceSqr( origin, dropship.s.trigger.GetOrigin() )
				if ( distance < radiusSqr )
				{
					if ( TryAddPlayerToCinematic( pilot, GetSlotGroupIndex( dropship ) ) )
					{
						print_digm( pilot.GetPlayerName() + " is on the dropship" )
						pilot.TouchGround() //Turn off jumpjet effect

						pilot.ContextAction_SetBusy() //Stop being necksnapped

						level.playersOnDropship[ pilot ] <- true
						pilot.SetIsValidChaseObserverTarget( false )
						if ( EVAL_PASSENGER_INVULNERABILITY )
							pilot.SetInvulnerable() //Cleared when ship dies
					}
				}
			}
		}
		wait 0
	}
}

// EvacShipMain for Survival: the end of the dropship's flight is the end of the match
function SurvivalEvacShipMain( health = EVAC_DROPSHIP_HEALTH, shield = EVAC_DROPSHIP_SHIELD_HEALTH )
{
	print_digm( "health = " + health + ", shield = " + shield )
	level.ent.EndSignal( "EvacCancelled" )

	wait GetTimeTillArrivalAnim()

	local create 	= GetSavedDropEvent( "EvacShipEpilogue_cr" )
	local event1 	= GetSavedDropEvent( "EvacShipEpilogue_e1" )
	local event2 	= GetSavedDropEvent( "EvacShipEpilogue_e2" )
	local event3 	= GetSavedDropEvent( "EvacShipEpilogue_e3" )
	local event4 	= GetSavedDropEvent( "EvacShipEpilogue_e4" )

	local dropship 	= SpawnCinematicDropship( create )
	level.dropship = dropship
	level.ent.Signal( "EvacDropship", { dropship = dropship } )

	//Add a pilot to the dropship
	local pilot = CreatePropDynamic( TEAM_MILITIA_CAPTAIN_MDL )
	pilot.SetParent( dropship, "ORIGIN" )
	pilot.MarkAsNonMovingAttachment()

	dropship.s.pilot <- pilot

	thread PlayAnimTeleport( pilot, "Militia_flyinA_idle_mac", dropship, "ORIGIN" )

	AddDamageCallback( "npc_dropship", Dropship_TookDamage )

	local dropshipSoul = CreateEntity( "titan_soul" )
	DispatchSpawn( dropshipSoul )
	level.dropship.SetTitanSoul( dropshipSoul )
	dropshipSoul.SetTitan( level.dropship )
	dropshipSoul.SetShieldHealthMax( shield )
	dropshipSoul.SetShieldHealth( shield )
	thread DropshipTitanShieldRegenThink( dropshipSoul, dropship )

	EvacShipTrigger( dropship ) //Enable players to jump onto the ship once dropship is created

	thread SurvivalEvacShipTriggerCheck( dropship )

	if ( level.evacCustomDropshipFunc )
		level.evacCustomDropshipFunc( dropship )

	thread RunEvacDropship( dropship, event1, event2, event3, event4 )

	dropship.ClearInvulnerable()
	dropship.SetHealth( health )
	dropship.SetMaxHealth( health )

	local dropshipSounds = []

	OnThreadEnd(
		function() : ( dropship, dropshipSounds )
		{
			HideEvacShipIconOnMinimap()

			if ( GetGameState() == eGameState.Playing )
			{
				SetEvacGameResult( dropship )
				thread EndEpilogue()
			}
			else
			{
				// the match was decided while the dropship was on its way: only end the evac
				FlagSet( "EvacFinished" )
			}

			if ( IsAlive( dropship ) )
			{
				return
			}
			else if ( IsValid( dropship ) )
			{
				foreach ( sound in dropshipSounds )
					StopSoundOnEntity( dropship, sound )

				KillPlayersOnDropship( dropship )
			}
		}
	)

	dropship.EndSignal( "OnDeath" )

	local soundPrefix
	if ( dropship.GetTeam() == TEAM_IMC )
		soundPrefix = "Goblin_IMC_"
	else if ( dropship.GetTeam() == TEAM_MILITIA )
		soundPrefix = "Crow_MCOR_"
	else Assert( false, "Unsupported Team!" )

	FlagWait( "EvacAnimStart" )
	local flyinSound = soundPrefix + "Evac_FlyIn"
	dropshipSounds.append( flyinSound )
	EmitSoundOnEntity( dropship, flyinSound )

	FlagWait( "EvacShipArrive" )
	FadeOutSoundOnEntity( dropship, flyinSound, 1.0 )
	local hoverSound = soundPrefix + "Evac_Hover"
	dropshipSounds.append( hoverSound )
	EmitSoundOnEntity( dropship, hoverSound )

	wait GetTimeTillDepartureAnim()

	FadeOutSoundOnEntity( dropship, hoverSound, 1.0 )
	local flyoutSound = soundPrefix + "Evac_FlyOut"
	dropshipSounds.append( flyoutSound )
	EmitSoundOnEntity( dropship, flyoutSound )

	FlagSet( "EvacShipLeave" )
	HideEvacShipIconOnMinimap()

	FlagWait( "EvacFinished" )
	thread EvacEscapeScore( dropship )
}

// The result of the match: level.nv.winningTeam is a bitmask of the winning teams in Survival
function SetEvacGameResult( dropship )
{
	local WinningTeams = 0
	foreach ( player, _ in level.playersOnDropship )
	{
		if ( !IsAlive( player ) )
			continue

		WinningTeams = WinningTeams | ( 1 << player.GetTeam() )
	}

	if ( IsAlive( dropship ) && WinningTeams != 0 )
	{
		SetWinLossReasons( "#EVAC_OBJ_DESC_EVAC_COMPLETE", "#EVAC_OBJ_DESC_ENEMY_EVAC_DENIED" )
		level.nv.winningTeam = WinningTeams
	}
	else
	{
		// the dropship was destroyed, or it left without a survivor
		if ( IsAlive( dropship ) )
			SetWinLossReasons( "#EVAC_OBJ_DESC_ENEMY_EVAC_DENIED", "#EVAC_OBJ_DESC_EVAC_DENIED" )
		else
			SetWinLossReasons( "#EVAC_OBJ_TITLE_ENEMY_DROPSHIP_DESTROYED", "#EVAC_OBJ_DESC_DROPSHIP_DESTROYED" )

		level.nv.winningTeam = ( 1 << TEAM_SPECTRE )
	}
	SetGameState( eGameState.WinnerDetermined )
}
