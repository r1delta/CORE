// Survival: the HUD. On the left, top to bottom: own health and lives, team XP and level, the number of teams and of survivors
// left, and the teammates, one row each, whose name goes red with the time until that player respawns while dead. At the bottom,
// the time until the local player respawns. The elements are in resource/ui/delta_hud.res. Everything shown is worked out from
// the current state in UpdateSurvivalHud, which runs on a timer and whenever the server reports a change.

const SURVIVAL_HUD_UPDATE_PERIOD = 0.1
const SURVIVAL_HUD_TEAM_MEMBER_ROWS = 2		// SurvivalTeamMemberLabel_<n> and SurvivalTeamMemberTimer_<n>: the teammates of a team of three

function main()
{
	Globalize( ServerCallback_TeamPointChanged )
	Globalize( ServerCallback_LifePointChanged )
	Globalize( ServerCallback_FriendlyPlayerRespawned )
	Globalize( ServerCallback_SurvivalTeamWipeout )
	Globalize( UpdateSurvivalHud )

	file.MyHPLabel <- null
	file.MyTeamPointLabel <- null
	file.AliveTeamLabel <- null
	file.AlivePilotLabel <- null
	file.MyTeamPlayerLabels <- []
	file.MyTeamPlayerTimers <- []
	file.RespawnTimerText <- null

	// what each label shows, so a label is only written when that changes
	file.shown <- {}
	file.hiddenForKillReplay <- false

	file.MyLifePoint <- 0
	file.TeamPoint <- null	// team XP, XP for the next level and team level from the server, null until it sent them

	// the teammates shown, by row: { player, alive, deathTime }, deathTime being when that player died while seen alive
	file.MyTeamPlayers <- []

	AddCallback_OnClientScriptInit( Initialize )
}

function Initialize( player )
{
	file.MyHPLabel = HudElement( "SurvivalMyHPLabel" )
	file.MyTeamPointLabel = HudElement( "SurvivalTeamPointLabel" )
	file.AliveTeamLabel = HudElement( "SurvivalAliveTeamLabel" )
	file.AlivePilotLabel = HudElement( "SurvivalAlivePilotLabel" )
	for ( local i = 0; i < SURVIVAL_HUD_TEAM_MEMBER_ROWS; i++ )
	{
		file.MyTeamPlayerLabels.append( HudElement( "SurvivalTeamMemberLabel_" + i ) )
		file.MyTeamPlayerTimers.append( HudElement( "SurvivalTeamMemberTimer_" + i ) )
	}
	file.RespawnTimerText = HudElement( "SurvivalRespawnTimer" )

	thread SurvivalHudThink()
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

function UpdateSurvivalHud()
{
	local player = GetLocalClientPlayer()
	if ( file.MyHPLabel == null || !IsValid( player ) )
		return

	// The kill replay puts the killer's card where these labels are, and shows the past, in which a dead team member
	// is alive again. The labels come back, written anew, when it is over.
	if ( IsWatchingKillReplay() )
	{
		if ( !file.hiddenForKillReplay )
		{
			file.hiddenForKillReplay = true
			foreach ( label in [ file.MyHPLabel, file.MyTeamPointLabel, file.AliveTeamLabel, file.AlivePilotLabel, file.RespawnTimerText ] )
				label.Hide()
			foreach ( label in file.MyTeamPlayerLabels )
				label.Hide()
			foreach ( label in file.MyTeamPlayerTimers )
				label.Hide()
		}
		return
	}

	if ( file.hiddenForKillReplay )
	{
		file.hiddenForKillReplay = false
		file.shown = {}
	}

	local team = player.GetTeam()
	local isSurvivor = team >= TEAM_SURVIVAL0 && team < TEAM_COUNT

	ShowMyHP( player )
	ShowMyTeamPoint( isSurvivor )
	UpdateHudAliveCount()
	SetupMyTeamMembers( player, isSurvivor )
	ShowMyTeamPlayerInfo()
	UpdateRespawnTimer( player, isSurvivor )
}

// True when the label has to be written: it does not show this state yet
function HudStateChanged( name, state )
{
	if ( name in file.shown && file.shown[name] == state )
		return false

	file.shown[name] <- state
	return true
}

function ShowMyHP( player )
{
	local health = player.GetHealth()
	local maxHealth = player.GetMaxHealth()

	if ( !HudStateChanged( "MyHP", "" + health + "/" + maxHealth + "/" + file.MyLifePoint ) )
		return

	file.MyHPLabel.SetText( "#SURVIVAL_MY_HP", health, maxHealth, file.MyLifePoint )
	file.MyHPLabel.Show()
}

// Spectres have no team XP
function ShowMyTeamPoint( isSurvivor )
{
	local teamPoint = isSurvivor ? file.TeamPoint : null

	if ( teamPoint == null )
	{
		if ( HudStateChanged( "MyTeamPoint", "" ) )
			file.MyTeamPointLabel.Hide()
		return
	}

	if ( !HudStateChanged( "MyTeamPoint", "" + teamPoint.TeamPoint + "/" + teamPoint.TeamPointMax + "/" + teamPoint.TeamLevel ) )
		return

	file.MyTeamPointLabel.SetText( "#SURVIVAL_TEAM_POINT", teamPoint.TeamPoint, teamPoint.TeamPointMax, teamPoint.TeamLevel + 1 )
	file.MyTeamPointLabel.Show()
}

// A team counts while it has a player on it, and a survivor counts while on such a team, dead or alive: a dead survivor
// is still in the match until out of lives, which moves that player to the Spectre team
function UpdateHudAliveCount()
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

	if ( HudStateChanged( "AliveTeam", TeamCount ) )
	{
		file.AliveTeamLabel.SetText( "#SURVIVAL_ALIVE_TEAM_COUNT", TeamCount )
		file.AliveTeamLabel.Show()
	}

	if ( HudStateChanged( "AlivePilot", PilotCount ) )
	{
		file.AlivePilotLabel.SetText( "#SURVIVAL_ALIVE_PILOT_COUNT", PilotCount )
		file.AlivePilotLabel.Show()
	}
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

function ShowMyTeamPlayerInfo()
{
	for ( local row = 0; row < SURVIVAL_HUD_TEAM_MEMBER_ROWS; row++ )
	{
		local label = file.MyTeamPlayerLabels[row]
		local timer = file.MyTeamPlayerTimers[row]
		local stateName = "MyTeamPlayer" + row
		local teamPlayer = row < file.MyTeamPlayers.len() ? file.MyTeamPlayers[row] : null

		// the team member can leave while the kill replay keeps SetupMyTeamMembers from running
		if ( teamPlayer == null || !IsValid( teamPlayer.player ) )
		{
			if ( HudStateChanged( stateName, "" ) )
			{
				label.Hide()
				timer.Hide()
			}
			continue
		}

		local name = teamPlayer.player.GetPlayerName()
		local respawnTime = 0
		if ( !teamPlayer.alive && teamPlayer.deathTime > 0 )
		{
			respawnTime = teamPlayer.deathTime + GetCurrentPlaylistVarInt( "riff_respawn_delay", 0 )
			if ( respawnTime < Time() )
				respawnTime = 0
		}

		if ( !HudStateChanged( stateName, name + "/" + ( teamPlayer.alive ? 1 : 0 ) + "/" + respawnTime ) )
			continue

		label.SetText( "#SURVIVAL_TEAM_MEMBER", name )
		if ( teamPlayer.alive )
			label.SetColor( 255, 255, 255, 255 )
		else
			label.SetColor( 255, 0, 0, 255 )
		label.Show()

		if ( respawnTime == 0 )
		{
			timer.Hide()
			continue
		}

		timer.SetAutoText( "#HUDAUTOTEXT_PLAINCOUNTDOWNTIMEPRECISE", HATT_GAME_COUNTDOWN_SECONDS_MILLISECONDS, respawnTime )
		if ( !timer.IsAutoText() )
			timer.EnableAutoText()
		timer.Show()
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

	if ( !HudStateChanged( "RespawnTimer", respawnTime ) )
		return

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
