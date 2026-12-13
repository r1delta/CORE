// Survival: the HUD.
//   - The score panel at the bottom left (MainHud_InitScoreBars in cl_main_hud.nut) has the team XP and the own health and
//     lives for rows instead of two teams' names and scores, and its bars are the way to the next team level and the health
//     (UpdateScorePanel).
//   - Above the score panel, the teammates, one row each: the name, the health or the time until that player
//     respawns, and his Titan. They are part of the cockpit's HUD, which is warped (scripts/screens/survival_hud.res):
//     every cockpit has its own elements, with what they show (SurvivalHud_CockpitCreated).
//   - At the top right, flat, the players the local player has killed, the teams left and the survivors left; at the
//     bottom, the time until the local player respawns (resource/ui/delta_hud.res).
// Everything shown is worked out from the current state in UpdateSurvivalHud, which runs on a timer and whenever the server
// reports a change.

const SURVIVAL_HUD_UPDATE_PERIOD = 0.1
const SURVIVAL_HUD_TEAM_MEMBER_ROWS = 2		// SurvivalTeamMember..._<n>: the teammates of a team of three

// A living teammate's Titan (GetTeamMemberTitan)
const TEAM_MEMBER_TITAN_NONE = 0
const TEAM_MEMBER_TITAN_BUILDING = 1
const TEAM_MEMBER_TITAN_READY = 2		// he can call it
const TEAM_MEMBER_TITAN_OUT = 3			// it is out while he is on foot
const TEAM_MEMBER_TITAN_IN = 4			// he is in it

const SURVIVAL_SPECTRE_ANNOUNCEMENT_DURATION = 8.0	// long enough to read what the two abilities do
const SURVIVAL_SPECTRE_HELP_FADE = 0.15				// as the announcement's own text fades in and out

const TEAM_MEMBER_ICON_PILOT = "../ui/icon_status_pilot_friendly"
const TEAM_MEMBER_ICON_TITAN = "../ui/icon_status_titan_friendly"

PrecacheHUDMaterial( TEAM_MEMBER_ICON_PILOT )
PrecacheHUDMaterial( TEAM_MEMBER_ICON_TITAN )

// The score panel's team icon: as in the free-for-all modes, the face of the player's character
// (GetCharacterFaceImage, the pictures the scoreboard shows there), and the Spectre's for everyone on the Spectre team
const TEAM_ICON_SPECTRE = "HUD/coop/coop_char_spectre"
foreach ( face in [ "brp_m", "cqp_m", "dmp_m", "brp_f", "cqp_f", "dmp_f", "atlas", "ogre", "stryder", "spectre" ] )
	PrecacheHUDMaterial( "HUD/coop/coop_char_" + face )

function main()
{
	Globalize( ServerCallback_TeamPointChanged )
	Globalize( ServerCallback_LifePointChanged )
	Globalize( ServerCallback_FriendlyPlayerRespawned )
	Globalize( ServerCallback_SurvivalTeamWipeout )
	Globalize( ServerCallback_SurvivalBecameSpectre )
	Globalize( UpdateSurvivalHud )

	file.Counts <- null				// the chips at the top right
	file.KillsLabel <- null
	file.AliveTeamLabel <- null
	file.AlivePilotLabel <- null
	file.CountsShown <- null		// what they show, null while they are hidden

	file.RespawnTimerText <- null
	file.RespawnTime <- null		// what it counts down to, 0 while it is hidden

	file.SpectreHelp <- []			// under the Spectre announcement, a line per ability (ShowSpectreHelp)

	file.MyLifePoint <- 0
	file.TeamPoint <- null	// team XP, XP for the next level and team level from the server, null until it sent them

	// the teammates shown, by row: { player, alive, deathTime }, deathTime being when that player died while seen alive
	file.MyTeamPlayers <- []

	AddCreatePilotCockpitCallback( SurvivalHud_CockpitCreated )
	AddCreateTitanCockpitCallback( SurvivalHud_CockpitCreated )
	AddCallback_OnClientScriptInit( Initialize )
}

function Initialize( player )
{
	local counts = HudElementGroup( "SurvivalCounts" )
	foreach ( name in [ "SurvivalKillsBG", "SurvivalKillsIcon", "SurvivalAliveTeamBG", "SurvivalAlivePilotBG", "SurvivalAlivePilotIcon" ] )
		counts.CreateElement( name )
	file.KillsLabel = counts.CreateElement( "SurvivalKillsLabel" )
	file.AliveTeamLabel = counts.CreateElement( "SurvivalAliveTeamLabel" )
	file.AlivePilotLabel = counts.CreateElement( "SurvivalAlivePilotLabel" )
	file.Counts = counts

	file.RespawnTimerText = HudElement( "SurvivalRespawnTimer" )

	foreach ( index, text in [ "#SURVIVAL_SPECTRE_TRANSFER_HINT", "#SURVIVAL_SPECTRE_TELEPORT_HINT" ] )
	{
		local label = HudElement( "SurvivalSpectreHelp_" + index )
		label.EnableKeyBindingIcons()
		label.SetText( text )
		file.SpectreHelp.append( label )
	}

	thread SurvivalHudThink()
}

// A cockpit's part of the HUD: the teammates' rows, and what each of them shows (shown), so that one is only written when
// that changes
function SurvivalHud_CockpitCreated( cockpit, player )
{
	local vgui = cockpit.GetMainVGUI()
	local panel = vgui.GetPanel()
	local hud = { shown = {}, rows = [] }

	for ( local i = 0; i < SURVIVAL_HUD_TEAM_MEMBER_ROWS; i++ )
	{
		local group = HudElementGroup( "SurvivalTeamMember" + i )
		local row = { group = group }
		group.CreateElement( "SurvivalTeamMemberBG_" + i, panel )
		row.icon <- group.CreateElement( "SurvivalTeamMemberIcon_" + i, panel )
		row.deadIcon <- group.CreateElement( "SurvivalTeamMemberDeadIcon_" + i, panel )
		row.name <- group.CreateElement( "SurvivalTeamMemberLabel_" + i, panel )
		row.info <- group.CreateElement( "SurvivalTeamMemberInfo_" + i, panel )
		row.titanIcon <- group.CreateElement( "SurvivalTeamMemberTitanIcon_" + i, panel )
		row.titanTime <- group.CreateElement( "SurvivalTeamMemberTitanTime_" + i, panel )
		hud.rows.append( row )
	}

	vgui.s.survivalHud <- hud
}

function SurvivalHudThink()
{
	for ( ;; )
	{
		UpdateSurvivalHud()
		wait SURVIVAL_HUD_UPDATE_PERIOD
	}
}

function ServerCallback_TeamPointChanged( TeamPoint, TeamPointMax, TeamLevel )
{
	file.TeamPoint = { TeamPoint = TeamPoint, TeamPointMax = TeamPointMax, TeamLevel = TeamLevel }
	UpdateSurvivalHud()
}

function ServerCallback_LifePointChanged( LifePoint )
{
	file.MyLifePoint = LifePoint
	UpdateSurvivalHud()
}

// A teammate respawned: his row stops counting down
function ServerCallback_FriendlyPlayerRespawned( PlayerEHandle )
{
	local respawnedPlayer = GetEntityFromEncodedEHandle( PlayerEHandle )
	foreach ( teamPlayer in file.MyTeamPlayers )
	{
		if ( teamPlayer.player == respawnedPlayer )
			teamPlayer.deathTime = 0
	}

	UpdateSurvivalHud()
}

// Another survivor team was wiped out: TeamCount survivor teams are left besides the local player's
function ServerCallback_SurvivalTeamWipeout( TeamCount )
{
	local announcement = CAnnouncement( TeamCount == 1 ? "#SURVIVAL_TEAM_WIPEOUT_ONE" : "#SURVIVAL_TEAM_WIPEOUT" )
	announcement.SetOptionalTextArgsArray( [ TeamCount ] )
	announcement.SetSubText( "" )
	announcement.SetHideOnDeath( false )

	AnnouncementFromClass( GetLocalViewPlayer(), announcement )
}

// The local player's team was wiped out and he is a Spectre now: what that is, and under it what his two abilities do
// with the keys they are on (Transfer in the ordnance slot, Teleport in the tactical slot), shown with the announcement
function ServerCallback_SurvivalBecameSpectre()
{
	local announcement = CAnnouncement( "#ANNIHILATE_TEAM" )
	announcement.SetSubText( "#PLAY_SPECTRE_TEAM" )
	announcement.SetDuration( SURVIVAL_SPECTRE_ANNOUNCEMENT_DURATION )
	announcement.SetHideOnDeath( false )
	announcement.SetOptionalFunc( { scope = this, func = ShowSpectreHelp } )

	AnnouncementFromClass( GetLocalViewPlayer(), announcement )
}

// Called by the announcement once it is on screen
function ShowSpectreHelp( announcement, vgui )
{
	thread SpectreHelpThink( announcement.GetDuration() )
}

function SpectreHelpThink( duration )
{
	foreach ( label in file.SpectreHelp )
	{
		label.Show()
		label.SetColor( 255, 255, 255, 0 )
		label.FadeOverTime( 255, SURVIVAL_SPECTRE_HELP_FADE, INTERPOLATOR_ACCEL )
	}

	wait duration - SURVIVAL_SPECTRE_HELP_FADE

	foreach ( label in file.SpectreHelp )
		label.FadeOverTime( 0, SURVIVAL_SPECTRE_HELP_FADE, INTERPOLATOR_ACCEL )

	wait SURVIVAL_SPECTRE_HELP_FADE

	foreach ( label in file.SpectreHelp )
		label.Hide()
}

function UpdateSurvivalHud()
{
	local player = GetLocalClientPlayer()
	if ( file.RespawnTimerText == null || !IsValid( player ) )
		return

	local team = player.GetTeam()
	local isSurvivor = team >= TEAM_SURVIVAL0 && team < TEAM_COUNT

	// the cockpit the view is in, and the HUD the player has while he has none
	local vgui = null
	local viewPlayer = GetLocalViewPlayer()
	local cockpit = IsValid( viewPlayer ) ? viewPlayer.GetCockpit() : null
	if ( IsValid( cockpit ) )
		vgui = cockpit.GetMainVGUI()
	if ( IsValid( vgui ) )
		UpdateScorePanel( vgui, player, isSurvivor )
	if ( player.cv != null && "clientHud" in player.cv && "mainVGUI" in player.cv.clientHud.s )
		UpdateScorePanel( player.cv.clientHud.s.mainVGUI, player, isSurvivor )

	local hud = IsValid( vgui ) && "survivalHud" in vgui.s ? vgui.s.survivalHud : null

	// The kill replay puts the killer's card over the HUD, and shows the past, in which a dead team member is alive
	// again. What is shown comes back, written anew, when it is over.
	if ( IsWatchingKillReplay() )
	{
		if ( file.CountsShown != null )
		{
			file.CountsShown = null
			file.Counts.Hide()
		}
		if ( hud != null && hud.shown.len() )
		{
			hud.shown.clear()
			foreach ( row in hud.rows )
				row.group.Hide()
		}
	}
	else
	{
		UpdateHudCounts( player )
		SetupMyTeamMembers( player, isSurvivor )
		if ( hud != null )
			ShowMyTeamPlayerInfo( hud )
	}

	UpdateRespawnTimer( player, isSurvivor )
}

// True when what a cockpit shows under a name has to be written: it does not show this state yet
function HudStateChanged( hud, name, state )
{
	local shown = hud.shown
	if ( name in shown && shown[name] == state )
		return false

	shown[name] <- state
	return true
}

// A score panel: the one of the cockpit the view is in, or the one the player has without a cockpit. Its first row is the
// team XP, with the way to the next team level as its bar; Spectres have no team XP. Its second row is the player's health
// and lives, with the health as its bar. A panel comes with the two teams' names and scores, and gets them again when the
// player changes teams (UpdateScoreboardTeamProperties): it is taken over when its first row is the team's name.
// RoundScoreThink leaves the bars of a panel that is taken over alone.
function UpdateScorePanel( vgui, player, isSurvivor )
{
	if ( !( "scoreboardProgressBars" in vgui.s ) )
		return

	local panel = vgui.s.scoreboardProgressBars
	if ( !( "survivalShown" in vgui.s ) || panel.Friendly_Team.IsAutoText() )
	{
		foreach ( label in [ panel.Friendly_Team, panel.Enemy_Team, panel.Friendly_Number, panel.Enemy_Number ] )
		{
			label.DisableAutoText()
			label.SetText( "" )
		}
		foreach ( bar in [ panel.ScoresFriendly, panel.ScoresEnemy ] )
		{
			bar.SetBarProgressSource( ProgressSource.PROGRESS_SOURCE_SCRIPTED )
			bar.SetBarProgressRemap( 0.0, 1.0, 0.011, 0.96 )
		}
		vgui.s.scoreBarsScripted <- true
		vgui.s.survivalShown <- { teamPoint = null, health = null, teamIcon = null }
	}
	local shown = vgui.s.survivalShown

	local teamIcon = player.GetTeam() == TEAM_SPECTRE ? TEAM_ICON_SPECTRE : GetCharacterFaceImage( player )
	if ( shown.teamIcon != teamIcon )
	{
		shown.teamIcon = teamIcon
		panel.GameInfo_Icon.SetImage( teamIcon )
	}

	local teamPoint = isSurvivor ? file.TeamPoint : null
	local teamPointState = teamPoint == null ? "" : teamPoint.TeamPoint + "/" + teamPoint.TeamPointMax
	if ( shown.teamPoint != teamPointState )
	{
		shown.teamPoint = teamPointState
		if ( teamPoint == null )
		{
			panel.Friendly_Team.SetText( "" )
			panel.ScoresFriendly.SetBarProgress( 0.0 )
		}
		else
		{
			panel.Friendly_Team.SetText( "#SURVIVAL_TEAM_POINT", teamPoint.TeamPoint, teamPoint.TeamPointMax )
			panel.ScoresFriendly.SetBarProgress( teamPoint.TeamPointMax > 0 ? min( teamPoint.TeamPoint.tofloat() / teamPoint.TeamPointMax, 1.0 ) : 1.0 )
		}
	}

	local health = max( 0, player.GetHealth() )		// a killing blow leaves it below zero
	local maxHealth = player.GetMaxHealth()
	local healthState = health + "/" + maxHealth + "/" + file.MyLifePoint
	if ( shown.health != healthState )
	{
		shown.health = healthState
		panel.Enemy_Team.SetText( "#SURVIVAL_MY_HP", health, maxHealth, file.MyLifePoint )
		panel.ScoresEnemy.SetBarProgress( maxHealth > 0 ? min( health.tofloat() / maxHealth, 1.0 ) : 0.0 )
	}
}

// The chips at the top right. A team counts while it has a player on it, and a survivor counts while on such a team, dead
// or alive: a dead survivor is still in the match until out of lives, which moves that player to the Spectre team. The
// kills are the players the local player has killed, as on a scoreboard.
function UpdateHudCounts( player )
{
	local teams = {}
	local PilotCount = 0

	foreach ( p in GetPlayerArray() )
	{
		local team = p.GetTeam()
		if ( team < TEAM_SURVIVAL0 || team >= TEAM_COUNT )
			continue

		teams[team] <- true
		PilotCount++
	}

	local TeamCount = teams.len()
	local kills = player.GetKillCount()

	local state = TeamCount + "/" + PilotCount + "/" + kills
	if ( file.CountsShown == state )
		return
	file.CountsShown = state

	file.AliveTeamLabel.SetText( "#SURVIVAL_ALIVE_TEAM_COUNT", TeamCount )
	file.AlivePilotLabel.SetText( PilotCount.tostring() )
	file.KillsLabel.SetText( kills.tostring() )
	file.Counts.Show()
}

// Finds the other players on the local player's team, one per row, and notes when each of them dies. A teammate keeps his
// row while he stays on the team.
function SetupMyTeamMembers( player, isSurvivor )
{
	local teamPlayers = []

	if ( isSurvivor )
	{
		local team = player.GetTeam()
		foreach ( p in GetPlayerArray() )
		{
			if ( p == player || p.GetTeam() != team )
				continue

			local teamPlayer = null
			foreach ( known in file.MyTeamPlayers )
			{
				if ( known.player == p )
				{
					teamPlayer = known
					break
				}
			}

			if ( teamPlayer == null )
				teamPlayer = { player = p, alive = false, deathTime = 0 }

			teamPlayers.append( teamPlayer )
			if ( teamPlayers.len() == SURVIVAL_HUD_TEAM_MEMBER_ROWS )
				break
		}
	}

	file.MyTeamPlayers = teamPlayers

	foreach ( teamPlayer in teamPlayers )
	{
		local alive = IsAlive( teamPlayer.player )
		if ( teamPlayer.alive && !alive )
			teamPlayer.deathTime = Time()
		teamPlayer.alive = alive
	}
}

// A living teammate's Titan. The server tells of the build (survivalTitanTime, mp/_gamemode_survival.nut).
function GetTeamMemberTitan( player )
{
	if ( player.IsTitan() )
		return TEAM_MEMBER_TITAN_IN

	if ( IsAlive( player.GetPetTitan() ) )
		return TEAM_MEMBER_TITAN_OUT

	local titanTime = player.nv.survivalTitanTime
	if ( titanTime < 0 )
		return TEAM_MEMBER_TITAN_NONE

	return titanTime <= Time() ? TEAM_MEMBER_TITAN_READY : TEAM_MEMBER_TITAN_BUILDING
}

// A teammate's row: his name, and under it his health while he is alive, the time until he respawns while he waits for
// that, in red, and that he is dead otherwise. The icon before it is a Pilot, a Titan while he is in his, or both while
// his Titan is out without him. At the end of the row is the Titan he can call, bright, or the Titan that is being
// built, faint, with the time until it is ready under it.
function ShowMyTeamPlayerInfo( hud )
{
	foreach ( index, row in hud.rows )
	{
		local stateName = "MyTeamPlayer" + index
		local teamPlayer = index < file.MyTeamPlayers.len() ? file.MyTeamPlayers[index] : null

		// the team member can leave while the kill replay keeps SetupMyTeamMembers from running
		if ( teamPlayer == null || !IsValid( teamPlayer.player ) )
		{
			if ( HudStateChanged( hud, stateName, "" ) )
				row.group.Hide()
			continue
		}

		local name = teamPlayer.player.GetPlayerName()
		local health = teamPlayer.alive ? teamPlayer.player.GetHealth() : 0
		local maxHealth = teamPlayer.alive ? teamPlayer.player.GetMaxHealth() : 0
		local respawnTime = 0
		if ( !teamPlayer.alive && teamPlayer.deathTime > 0 )
		{
			respawnTime = teamPlayer.deathTime + GetCurrentPlaylistVarInt( "riff_respawn_delay", 0 )
			if ( respawnTime < Time() )
				respawnTime = 0
		}

		local titan = teamPlayer.alive ? GetTeamMemberTitan( teamPlayer.player ) : TEAM_MEMBER_TITAN_NONE
		local titanTime = titan == TEAM_MEMBER_TITAN_BUILDING ? teamPlayer.player.nv.survivalTitanTime : 0

		if ( !HudStateChanged( hud, stateName, name + "/" + ( teamPlayer.alive ? 1 : 0 ) + "/" + health + "/" + maxHealth + "/" + respawnTime + "/" + titan + "/" + titanTime ) )
			continue

		local info = row.info
		if ( info.IsAutoText() )
			info.DisableAutoText()

		row.name.SetText( name )
		if ( teamPlayer.alive )
		{
			info.SetText( "#SURVIVAL_TEAM_MEMBER_HP", health, maxHealth )
			info.SetColor( 255, 255, 255, 255 )
		}
		else if ( respawnTime == 0 )
		{
			info.SetText( "#SURVIVAL_TEAM_MEMBER_DEAD" )
			info.SetColor( 255, 0, 0, 255 )
		}
		else
		{
			info.SetAutoText( "#SURVIVAL_TEAM_MEMBER_RESPAWN", HATT_GAME_COUNTDOWN_SECONDS, respawnTime )
			info.EnableAutoText()
			info.SetColor( 255, 0, 0, 255 )
		}

		switch ( titan )
		{
			case TEAM_MEMBER_TITAN_IN:
				row.icon.SetImage( TEAM_MEMBER_ICON_TITAN )
				break
			case TEAM_MEMBER_TITAN_OUT:
				row.icon.SetImage( SCOREBOARD_MATERIAL_STATUS_ALIVE_WITH_PET )
				break
			default:
				row.icon.SetImage( TEAM_MEMBER_ICON_PILOT )
		}
		// the scoreboard's picture is white, the other two have the friendly blue
		if ( titan == TEAM_MEMBER_TITAN_OUT )
			row.icon.SetColor( 110, 185, 240, 255 )
		else
			row.icon.SetColor( 255, 255, 255, 255 )

		if ( titan == TEAM_MEMBER_TITAN_BUILDING )
		{
			row.titanTime.SetAutoText( "", HATT_COUNTDOWN_TIME, titanTime )
			if ( !row.titanTime.IsAutoText() )
				row.titanTime.EnableAutoText()
		}
		row.group.Show()
		row.titanIcon.SetAlpha( titan == TEAM_MEMBER_TITAN_READY ? 255 : 70 )
		if ( teamPlayer.alive )
			row.deadIcon.Hide()
		else
			row.icon.Hide()
		if ( titan != TEAM_MEMBER_TITAN_READY && titan != TEAM_MEMBER_TITAN_BUILDING )
			row.titanIcon.Hide()
		if ( titan != TEAM_MEMBER_TITAN_BUILDING )
			row.titanTime.Hide()
	}
}

// The time until the local player respawns shows while a survivor is dead and waiting, but not over the kill replay.
// Spectres are left out: they respawn without the delay being shown, and nobody respawns once the evac has started.
function UpdateRespawnTimer( player, isSurvivor )
{
	local respawnTime = 0
	if ( isSurvivor && !IsAlive( player ) && !IsWatchingKillReplay() && player.cv.killReplayTimeOfDeath > 0 )
	{
		respawnTime = player.cv.killReplayTimeOfDeath + GetCurrentPlaylistVarInt( "riff_respawn_delay", 0 )
		if ( respawnTime < Time() )
			respawnTime = 0
	}

	if ( file.RespawnTime == respawnTime )
		return
	file.RespawnTime = respawnTime

	if ( respawnTime == 0 )
	{
		file.RespawnTimerText.Hide()
		return
	}

	file.RespawnTimerText.SetAutoText( "#SURVIVAL_LEFT_RESPAWN_TIME", HATT_GAME_COUNTDOWN_SECONDS_MILLISECONDS, respawnTime )
	if ( !file.RespawnTimerText.IsAutoText() )
		file.RespawnTimerText.EnableAutoText()
	file.RespawnTimerText.SetAlpha( 0 )
	file.RespawnTimerText.Show()
	file.RespawnTimerText.FadeOverTime( 255, 0.5 )
}
