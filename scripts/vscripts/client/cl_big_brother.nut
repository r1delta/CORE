// Defuse (game mode "bb", see mp/big_brother.nut), client side:
//   the icon over each bomb site, with what to do there, how far it is and, around the icon, the bomb's fuse
//   the notice at the left when a bomb is planted: the site and the countdown to the explosion
//   the notice to the planter's team while he plants
//   the view of the explosion from outside
//   the announcements at the start of a round
// The HUD elements of the notices are in resource/ui/delta_hud.res; the site icons are the hardpoint icons of
// resource/ui/mpcapturepoint.res.

const BB_ICON_OFFSET_Z = 95				// the site icon floats this far above the panel's origin
const BB_TIMER_FLASH_TIME = 15.0		// the countdown flashes red and yellow for its last seconds
const BB_ROUND_ANNOUNCEMENT_TIME = 5.0

function main()
{
	PrecacheHUDMaterial( "HUD/capture_point_status_round_blue_hacked_a" )
	PrecacheHUDMaterial( "HUD/capture_point_status_round_blue_hacked_b" )
	PrecacheHUDMaterial( "HUD/capture_point_status_round_orange_hacked_a" )
	PrecacheHUDMaterial( "HUD/capture_point_status_round_orange_hacked_b" )
	PrecacheHUDMaterial( "HUD/stopwatch_icon" )
	PrecacheHUDMaterial( "HUD/notification_bg_black" )
	PrecacheHUDMaterial( "HUD/notification_bg_yellow" )

	file.bigBrotherPanelNames <- { bb_panel_a = 0, bb_panel_b = 1 }
	file.controlPanels <- {}

	// the bomb notice
	file.bombHud <- null				// group of everything in it
	file.bombHudBG <- null
	file.bombHudSiteLabel <- null
	file.bombHudTimer <- null
	file.bombHudNotification <- null
	file.bombHudSubNotification <- null
	file.bombHudShownFor <- null		// the time the bomb whose notice is up was planted at, null with no notice up
	file.plantingNotification <- null
	file.isPanelHackingStart <- false

	AddCreateCallback( "prop_bigbrother_panel", BigBrotherControlPanelCreate )

	RegisterServerVarChangeCallback( "gameState", VarChangedCallback_GameStateChanged )
	RegisterServerVarChangeCallback( "attackingTeam", UpdateBBPanels )
	RegisterServerVarChangeCallback( "BigbrotherPanelHacked", UpdateBBPanels )
	RegisterServerVarChangeCallback( "BigBrotherPanelExplosion", UpdateBBPanels )

	RegisterSignal( "BBBombHudChanged" )

	AddCallback_OnClientScriptInit( BB_AddPlayer )

	Globalize( ClientCodeCallback_OnBBPanelChanged )
	Globalize( BBpanelChanged )
	Globalize( BB_GameModeAnnouncement )
	Globalize( SCB_BBAttackerHacks )
	Globalize( SCB_BBDefenderHacks )
	Globalize( SCB_BBPanelHackingStart )
	Globalize( SCB_BBPanelHackingEnd )
	Globalize( SCB_BBExplosion )
	Globalize( SCB_BBPreMatchStart )
}

// The engine calls this when what a panel tells the clients about its bomb changes (in progress, start time, fuse).
function ClientCodeCallback_OnBBPanelChanged( panel )
{
	if ( !IsValid( panel ) )
		return

	BBpanelChanged( panel )
}

function BB_AddPlayer( player )
{
	local group = HudElementGroup( "BBPanelHacksHudElement" )

	file.bombHudBG = group.CreateElement( "BBPanelHackedNotificationBG" )
	group.CreateElement( "BBPanelStopWatchBG" )
	group.CreateElement( "BBPanelStopWatchIcon" )
	file.bombHudSiteLabel = group.CreateElement( "BBPanelLabel" )
	file.bombHudTimer = group.CreateElement( "BBPanelTimerNotification" )
	file.bombHudNotification = group.CreateElement( "BBPanelHackedNotification" )
	file.bombHudSubNotification = group.CreateElement( "BBPanelHackedSubNotification" )
	group.Hide()
	file.bombHud = group

	file.plantingNotification = HudElement( "MyTeamPlayerBBPanelHacking" )
	file.plantingNotification.Hide()

	DisableFreeCamMode()
	ClearCrosshairPriority( crosshairPriorityLevel.FREECAM )

	// a panel may have been created before the HUD was
	UpdateBBPanels()

	thread BBPanelsThink()
}

// A panel changes hands on the server (planted, defused, reset for the next round) and the local player's view can move to a
// player of the other team (kill replay, spectating): what the icons and the panels' screens show follows within a moment.
function BBPanelsThink()
{
	local shownViewTeam = null

	for ( ;; )
	{
		wait 0.2

		local player = GetLocalViewPlayer()
		if ( !IsValid( player ) )
			continue

		local changed = player.GetTeam() != shownViewTeam
		shownViewTeam = player.GetTeam()

		foreach ( panel in file.controlPanels )
		{
			if ( !IsValid( panel ) || panel.GetTeam() == panel.s.shownTeam )
				continue

			changed = true
		}

		if ( !changed )
			continue

		UpdateBBPanels()

		foreach ( panel in file.controlPanels )
		{
			if ( IsValid( panel ) )
				BBPanelRefresh( panel )
		}
	}
}

function VarChangedCallback_GameStateChanged()
{
	if ( GetGameState() >= eGameState.WinnerDetermined )
		file.isPanelHackingStart = false

	UpdateBBPanels()
}

function UpdateBBPanels()
{
	foreach ( index, panel in file.controlPanels )
	{
		if ( IsValid( panel ) )
			BigBrotherUpdatePanel( panel, index )
	}

	UpdateBombHud()
}

function BigBrotherControlPanelCreate( ent, isRecreate )
{
	local name = ent.GetName()
	if ( !( name in file.bigBrotherPanelNames ) )
		return

	local index = file.bigBrotherPanelNames[ name ]
	file.controlPanels[ index ] <- ent

	local worldIcon = HudElementGroup( "CapturePoint_" + index )
	worldIcon.CreateElement( "CapturePointIcon_" + index )
	local progressBar = worldIcon.CreateElement( "CapturePointIconBG_" + index )

	local offset = Vector( 0, 0, BB_ICON_OFFSET_Z )
	worldIcon.SetEntity( ent, offset, 0.5, 1.0 )
	worldIcon.SetClampToScreen( CLAMP_RECT )
	worldIcon.SetADSFade( deg_cos( 5 ), deg_cos( 2 ), 0, 1 )
	worldIcon.SetWorldSpaceScale( 0.7, 1.0, 500, 3500 )

	ent.s.worldIcon <- worldIcon
	ent.s.progressBar <- progressBar
	ent.s.inProgress <- false	// the fuse is drawn around the icon
	ent.s.shownTeam <- null		// the panel's team when the icon was last worked out

	// the distance to the site, under the icon
	ent.s.statusText <- HudElement( "CaptureBarStatus_" + index )
	ent.s.statusText.SetEntity( ent, offset, 0.5, 0.0 )
	ent.s.statusText.SetClampToScreen( CLAMP_RECT )
	ent.s.statusText.SetADSFade( deg_cos( 5 ), deg_cos( 2 ), 0, 1 )
	ent.s.statusText.SetAutoTextVector( "#HUD_DISTANCE_METERS", HATT_DISTANCE_METERS, ent.GetOrigin() )
	ent.s.statusText.SetText( "" )

	if ( !ent.s.statusText.IsAutoText() )
		ent.s.statusText.EnableAutoText()

	// what to do at the site, over the icon
	ent.s.labelText <- HudElement( "CaptureBarLabel_" + index )
	ent.s.labelText.SetADSFade( deg_cos( 5 ), deg_cos( 2 ), 0, 1 )

	BigBrotherUpdatePanel( ent, index )
	BBpanelChanged( ent )
}

function BigBrotherUpdatePanel( panel, index )
{
	local player = GetLocalViewPlayer()
	if ( !IsValid( player ) )
		return

	local team = player.GetTeam()
	local panelTeam = panel.GetTeam()
	local gameState = GetGameState()

	panel.s.shownTeam = panelTeam

	// the sites are marked from the prematch until the round is decided
	local shown = panelTeam != TEAM_UNASSIGNED && !IsBigBrotherPanelExplosion() && ( team == TEAM_IMC || team == TEAM_MILITIA )
	shown = shown && gameState >= eGameState.Prematch && gameState <= eGameState.SuddenDeath

	if ( !shown )
	{
		panel.s.worldIcon.Hide()
		panel.s.statusText.Hide()
		panel.s.labelText.Hide()
		return
	}

	local icons = GetCapturePointStatusIcon( panel, index )
	local icon
	local color

	if ( team == panelTeam )
	{
		icon = icons.friendly
		color = StringToColors( CAPTURE_POINT_COLOR_FRIENDLY )
	}
	else
	{
		icon = icons.enemy
		color = StringToColors( CAPTURE_POINT_COLOR_ENEMY )
	}

	if ( panelTeam != level.nv.attackingTeam )
	{
		panel.s.inProgress = false
		panel.s.progressBar.SetBarProgress( 0 )
	}

	panel.s.worldIcon.GetElement( "CapturePointIcon_" + index ).SetImage( icon )
	panel.s.progressBar.SetColor( color.r, color.g, color.b, color.a )

	panel.s.worldIcon.Show()
	panel.s.statusText.Show()
	panel.s.labelText.Show()
	panel.s.labelText.SetText( GetBBPanelStatusText() )
}

// The bomb at a panel was planted, or is gone: its fuse runs around the site's icon, and the bomb notice follows.
function BBpanelChanged( panel )
{
	// a panel that is no bomb site of this match, or one whose icon is not made yet
	if ( !( "progressBar" in panel.s ) )
		return

	if ( panel.GetBBPanelInProgress() )
	{
		if ( !panel.s.inProgress )
		{
			local player = GetLocalViewPlayer()
			local color
			if ( IsValid( player ) && player.GetTeam() == level.nv.attackingTeam )
				color = StringToColors( CAPTURE_POINT_COLOR_FRIENDLY )
			else
				color = StringToColors( CAPTURE_POINT_COLOR_ENEMY )

			local startHackingTime = panel.GetBBPanelStartHackingTime()
			local estimatedTime = panel.GetBBPanelEstimatedHackingTime()

			local curProgress = 0
			if ( startHackingTime != 0 && estimatedTime > 0 )
			{
				local timePassed = Time() - startHackingTime
				curProgress = timePassed / estimatedTime
				estimatedTime = max( 0, estimatedTime - timePassed )
			}

			panel.s.progressBar.SetBarProgressOverTime( curProgress, 1, estimatedTime )
			panel.s.progressBar.SetColor( color.r, color.g, color.b, color.a )
			panel.s.inProgress = true
		}
	}
	else
	{
		panel.s.inProgress = false
		panel.s.progressBar.SetBarProgress( 0 )
	}

	UpdateBombHud()
}

function GetCapturePointStatusIcon( panel, index )
{
	local letter = [ "a", "b" ][ index ]
	local table = {}

	if ( panel.GetTeam() == level.nv.attackingTeam ) // a bomb is planted here
	{
		table.friendly <- "HUD/capture_point_status_round_blue_hacked_" + letter
		table.enemy <- "HUD/capture_point_status_round_orange_hacked_" + letter
	}
	else
	{
		table.friendly <- "HUD/capture_point_status_round_blue_" + letter
		table.enemy <- "HUD/capture_point_status_round_orange_" + letter
	}

	return table
}

function GetBBPanelStatusText()
{
	local attacking = GetLocalViewPlayer().GetTeam() == level.nv.attackingTeam

	if ( IsBigBrotherPanelHacked() )
		return attacking ? "#BB_PANEL_STATUS_HACK_DEFENCE" : "#BB_PANEL_STATUS_HACK_ATTACK"

	return attacking ? "#BB_PANEL_STATUS_HACK" : "#BB_PANEL_STATUS_DEFENCE"
}


// ---- the bomb notice ----

// The panel with a bomb ticking at it, null if there is none.
function GetPanelWithBomb()
{
	foreach ( panel in file.controlPanels )
	{
		if ( IsValid( panel ) && panel.GetBBPanelInProgress() && panel.GetBBPanelStartHackingTime() != 0 )
			return panel
	}

	return null
}

// Puts the bomb notice up when a bomb is ticking and takes it down when none is. Worked out from the panels' state, so it
// is right for a player who joins with a bomb planted too.
function UpdateBombHud()
{
	if ( file.bombHud == null )
		return

	local panel = null
	if ( GetGameState() == eGameState.Playing && !IsBigBrotherPanelExplosion() )
		panel = GetPanelWithBomb()

	if ( panel == null )
	{
		if ( file.bombHudShownFor != null )
		{
			file.bombHudShownFor = null
			thread HideBombHud()
		}
		return
	}

	local plantedTime = panel.GetBBPanelStartHackingTime()
	if ( file.bombHudShownFor == plantedTime )
		return

	file.bombHudShownFor = plantedTime
	thread ShowBombHud( panel, plantedTime + panel.GetBBPanelEstimatedHackingTime() )
}

function ShowBombHud( panel, explosionTime )
{
	level.ent.Signal( "BBBombHudChanged" )
	level.ent.EndSignal( "BBBombHudChanged" )

	local player = GetLocalClientPlayer()

	// the round's clock shows the fuse now, no need for "round ends in"
	if ( player.cv.hud.s.lastEventNotificationText == "#GAMEMODE_ROUND_END_IN_N_SECONDS" )
		ClearEventNotification()

	local attacking = GetLocalViewPlayer().GetTeam() == level.nv.attackingTeam

	file.bombHudSiteLabel.SetText( file.bigBrotherPanelNames[ panel.GetName() ] == 0 ? "#BIG_BROTHER_PANEL_A" : "#BIG_BROTHER_PANEL_B" )
	file.bombHudNotification.SetText( "#BB_VIRUS_LAUNCHED" )
	file.bombHudSubNotification.SetText( attacking ? "#BB_DEFEND_THE_PANEL" : "#BB_HACK_THE_PANEL" )
	file.bombHudNotification.SetColor( 255, 255, 255, 255 )

	file.bombHudTimer.SetAutoText( "#HUDAUTOTEXT_PLAINCOUNTDOWNTIMEPRECISE", HATT_GAME_COUNTDOWN_SECONDS_MILLISECONDS, explosionTime )
	if ( !file.bombHudTimer.IsAutoText() )
		file.bombHudTimer.EnableAutoText()

	file.bombHud.SetAlpha( 0 )
	file.bombHud.Show()
	file.bombHud.FadeOverTime( 255, 1.0 )

	thread BombHudTimerColor( explosionTime )

	wait 0.5

	// the yellow flash behind the notice fades and leaves the text yellow
	file.bombHudBG.FadeOverTime( 0, 3.0 )
	file.bombHudNotification.ColorOverTime( 255, 246, 0, 255, 1.5 )

	wait 1.5

	// the notice blinks three times
	for ( local i = 0; i < 6; i++ )
	{
		local alpha = i % 2 == 0 ? 0 : 255
		file.bombHudNotification.FadeOverTime( alpha, 0.5 )
		file.bombHudSubNotification.FadeOverTime( alpha, 0.5 )
		wait 0.5
	}
}

function BombHudTimerColor( explosionTime )
{
	level.ent.EndSignal( "BBBombHudChanged" )

	file.bombHudTimer.SetColor( 255, 255, 255, 255 )

	local flashStart = explosionTime - BB_TIMER_FLASH_TIME
	if ( flashStart > Time() )
		wait flashStart - Time()

	while ( Time() < explosionTime )
	{
		file.bombHudTimer.ColorOverTime( 255, 0, 0, 255, 0.5 )
		wait 0.5
		file.bombHudTimer.ColorOverTime( 255, 255, 0, 255, 0.5 )
		wait 0.5
	}
}

function HideBombHud()
{
	level.ent.Signal( "BBBombHudChanged" )
	level.ent.EndSignal( "BBBombHudChanged" )

	if ( file.bombHudTimer.IsAutoText() )
		file.bombHudTimer.DisableAutoText()

	file.bombHud.FadeOverTime( 0, 1.5 )

	wait 1.5

	file.bombHud.Hide()
}

function SCB_BBAttackerHacks( playerHandle )
{
	UpdateBBPanels()
}

function SCB_BBDefenderHacks( playerHandle )
{
	UpdateBBPanels()
}


// ---- "your teammate is planting the bomb" ----

function SCB_BBPanelHackingStart()
{
	if ( file.isPanelHackingStart )
		return

	thread AnnouncementHackingStart()
}

function SCB_BBPanelHackingEnd()
{
	file.isPanelHackingStart = false
}

function AnnouncementHackingStart()
{
	file.isPanelHackingStart = true

	local text = [
		"#BB_TEAMMATE_LAUNCHING_VIRUS1",
		"#BB_TEAMMATE_LAUNCHING_VIRUS2",
		"#BB_TEAMMATE_LAUNCHING_VIRUS3",
		"#BB_TEAMMATE_LAUNCHING_VIRUS4",
	]

	local notification = file.plantingNotification
	local index = 0

	notification.SetText( text[ index ] )
	notification.Show()
	notification.SetAlpha( 0 )
	notification.FadeOverTime( 255, 1.0 )

	while ( file.isPanelHackingStart )
	{
		wait 0.5

		index = ( index + 1 ) % text.len()
		notification.SetText( text[ index ] )
	}

	notification.FadeOverTime( 0, 1.0 )

	wait 1.0

	// a new hack may have begun while it faded
	if ( !file.isPanelHackingStart )
		notification.Hide()
}


// ---- the explosion, seen from outside ----

function SCB_BBExplosion( originX, originY, originZ, angleX, angleY, angleZ )
{
	EnableFreeCamMode( originX, originY, originZ, angleX, angleY, angleZ )
	SetCrosshairPriorityState( crosshairPriorityLevel.FREECAM, CROSSHAIR_STATE_HIDE_ALL )
}

function SCB_BBPreMatchStart()
{
	DisableFreeCamMode()
	ClearCrosshairPriority( crosshairPriorityLevel.FREECAM )

	file.isPanelHackingStart = false

	UpdatePlayerStatusCounts()
	UpdateBBPanels()
}


// ---- announcements ----

// The server asks for this as a round's prematch begins and again as the round starts (ServerCallback_GameModeAnnouncement).
// Prematch of the first round and of the first round after the sides switch: the mode, what the local player's team has to
// do and how many rounds win the match. Round start: the round's number and what the team has to do.
function BB_GameModeAnnouncement()
{
	local player = GetLocalClientPlayer()
	local attacking = player.GetTeam() == level.nv.attackingTeam
	local goal = attacking ? "#GAMEMODE_BIG_BROTHER_ATTACK" : "#GAMEMODE_BIG_BROTHER_DEFEND"

	switch ( GetGameState() )
	{
		case eGameState.Prematch:
			local roundsPlayed = GetRoundsPlayed()
			if ( roundsPlayed != 0 && !( HasSwitchedSides() && roundsPlayed == level.nv.switchedSides ) )
				return

			local announcement = CAnnouncement( GAMETYPE_TEXT[ BIG_BROTHER ] )
			announcement.SetIcon( GAMETYPE_ICON[ BIG_BROTHER ] )
			announcement.SetSubText( goal )
			announcement.SetSubText2( "#GAMEMODE_ROUND_WIN_CONDITION", GetRoundScoreLimit_FromPlaylist() )
			announcement.SetDuration( 3.0 )
			AnnouncementFromClass( player, announcement )
			break

		case eGameState.Playing:
			local limit = GetRoundScoreLimit_FromPlaylist()
			local announcement

			// both teams are one round from the match
			if ( GameRules.GetTeamScore( TEAM_IMC ) == limit - 1 && GameRules.GetTeamScore( TEAM_MILITIA ) == limit - 1 )
			{
				announcement = CAnnouncement( "#GAMEMODE_FINAL_ROUND" )
			}
			else
			{
				announcement = CAnnouncement( "#GAMEMODE_CURRENT_ROUND" )
				announcement.SetOptionalTextArgsArray( [ GetRoundsPlayed() + 1 ] )
			}

			announcement.SetSubText( goal )
			announcement.SetDuration( BB_ROUND_ANNOUNCEMENT_TIME )
			AnnouncementFromClass( player, announcement )
			break
	}

	if ( level.hasMatchLossProtection )
		delaythread( 2.0 ) SetTimedEventNotification( 6.0, "#LATE_JOIN_NO_LOSS" )
}
