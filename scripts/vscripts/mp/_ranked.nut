// Ranked Play (the Rank Chip), server side: who plays a match ranked, what each of them contributes, the performance
// rated from that, and the battlemarks, rank and season the end of the match leads to.
//
// A match counts when its playlist and game mode support Ranked Play (MatchSupportsRankedPlay) and the server is one
// that counts it (Ranked_GetServerIneligibleReason). A player plays it ranked with the Rank Chip turned on, qualified
// (PlayerQualifiedForRanked) and connected before it is too late in the match (TooLateForRanked).
//
// Performance is the rate of contribution: 100 * contribution per minute / par of the game mode (mp/_ranked_gamemodes),
// the result of the match adding or taking RankedWinLossPercent of it at the end (Ranked_GetResultModifier). The
// battlemark goals of the player's battlemark count (_ranked_gems) say how many battlemarks it wins; missing the first
// goal damages the last battlemark, or loses it when it is damaged already (or with the playlist's "ranked_lose_gem" on).

const RANKED_PERFORMANCE_UPDATE_INTERVAL	= 2.0	// seconds between performance updates to the Rank Chip
const RANKED_MIN_MINUTES					= 3.0	// a rate needs time: a player counts as present this long at least
const RANKED_MAX_PERFORMANCE				= 200.0
const RANKED_MIN_HUMANS_PER_TEAM			= 2		// fewer at the end of the match: "low player count"
const RANKED_MIN_TIME_PLAYED_FRACTION		= 0.5	// present for less of the match: "low time played"
const RANKED_IN_MATCH_ENABLE_SECONDS		= 70	// the in-match menu offers the Rank Chip for 60 seconds after loading
const RANKED_SEASON_SETBACK_GEMS			= 15	// battlemarks a new season takes

function main()
{
	Globalize( Ranked_GetServerIneligibleReason )
	Globalize( Ranked_FinishMatch )
	Globalize( Ranked_PlayedMatch )
	Globalize( Ranked_GetScoreboardRank )
	Globalize( Ranked_GetMatchPerformance )

	// Reading the addon list reads files: once per map
	file.addonCount <- ( "GetEnabledAddonCount" in getroottable() ) ? GetEnabledAddonCount() : null
	file.playedSeconds <- 0.0	// time the match was in play before playingSince
	file.playingSince <- null	// when the match last went into play (Playing or SuddenDeath)
	file.started <- false
	file.finished <- false
	file.voidReason <- null		// why a match that counted stopped counting
	file.results <- {}			// player -> performance, for the players the finished match counted for

	AddClientCommandCallback( "JoinRankedPlay", ClientCommand_JoinRankedPlay )
	AddClientCommandCallback( "ViewRankedIntro", ClientCommand_ViewRankedIntro )
	AddClientCommandCallback( "SetPlayRankedOn", ClientCommand_SetPlayRankedOn )
	AddClientCommandCallback( "SetPlayRankedOff", ClientCommand_SetPlayRankedOff )
	AddCallback_OnClientConnected( Ranked_OnClientConnected )

	if ( IsLobby() )
		return

	AddClientCommandCallback( "SetPlayRankedOnInGame", ClientCommand_SetPlayRankedOnInGame )

	if ( !level.rankedPlayEnabled )
		return

	SetOnScoreEventFunc( Leagues_OnScoreEvent )
	AddDeathCallback( "player", Ranked_OnPlayerDeath )
	if ( eRankedContributionType.DAMAGED_TITAN in GetContributionContTypes() )
	{
		AddDamageCallback( "player", Ranked_OnTitanDamaged )
		AddDamageCallback( "npc_titan", Ranked_OnTitanDamaged )
	}

	AddCallback_GameStateEnter( eGameState.Playing, Ranked_StartClock )
	AddCallback_GameStateEnter( eGameState.SuddenDeath, Ranked_StartClock )
	AddCallback_GameStateEnter( eGameState.WinnerDetermined, Ranked_StopClock )
	AddCallback_GameStateEnter( eGameState.SwitchingSides, Ranked_StopClock )
	AddCallback_GameStateEnter( eGameState.Epilogue, Ranked_StopClock )
}

//---------------------------------------------------------
// Which servers and matches count
//---------------------------------------------------------

// Why this server does not count Ranked Play, or null when it does. Ranked Play counts where achievements do (no
// cheats) and the game is the game: no campaign, no addons, no playlist settings changed from the playlist's own
// (a private match's settings included). The player limit may differ.
function Ranked_GetServerIneligibleReason()
{
	// The campaign playlist, and any playlist that runs the campaign's cinematic mode (its playlist var can be
	// overridden on either).
	if ( GetCurrentPlaylistName() == CAMPAIGN || GetCinematicMode() )
		return "campaign"

	if ( !AchievementsEarnable() )
		return "cheats"

	if ( file.addonCount == null )
		return "this R1Delta cannot tell whether addons are enabled"

	if ( file.addonCount > 0 )
		return "addons"

	local changed = GetChangedPlaylistVar()
	if ( changed != null )
		return "playlist setting " + changed

	return null
}

// The playlist vars that can differ from the playlist (as overrides): the private match settings and the score and
// time limits of the game mode (of every Ranked Play game mode in the lobby, where the next match is set up).
function GetChangedPlaylistVar()
{
	local vars = []
	foreach ( pmVar, playlistVar in playlistVarMap )
	{
		if ( pmVar.find( "pm_" ) == 0 && playlistVar != "" )
			vars.append( playlistVar )
	}

	local modes = IsLobby() ? TableKeysToArray( level.rankedInitFuncs ) : [ GAMETYPE ]
	foreach ( mode in modes )
	{
		foreach ( suffix in [ "_scorelimit", "_timelimit", "_roundscorelimit", "_roundtimelimit" ] )
			vars.append( mode + suffix )
	}

	foreach ( var in vars )
	{
		if ( GetCurrentPlaylistVarOrUseValue( var, "" ) != GetCurrentPlaylistVarOrUseValueOriginal( var, "" ) )
			return var
	}

	return null
}

function Ranked_MatchCounts()
{
	return level.rankedPlayEnabled && file.voidReason == null && Ranked_GetServerIneligibleReason() == null
}

function Ranked_UpdateUIVars()
{
	if ( IsLobby() )
	{
		level.ui.rankedPlayAvailable = Ranked_GetServerIneligibleReason() == null
		return
	}

	local counts = Ranked_MatchCounts()
	level.ui.rankedPlayAvailable = counts
	if ( counts && TooLateForRanked() )
		level.ui.rankEnableMode = eRankEnabledModes.TOO_LATE
	else if ( counts )
		level.ui.rankEnableMode = eRankEnabledModes.ALLOWED_DURING_PERSONAL_GRACE_PERIOD
	else
		level.ui.rankEnableMode = eRankEnabledModes.NOT_ENOUGH_PEOPLE
}

//---------------------------------------------------------
// Players
//---------------------------------------------------------

function Ranked_OnClientConnected( player )
{
	if ( !player.IsBot() )
		thread Ranked_InitPlayer( player )
}

function Ranked_InitPlayer( player )
{
	player.EndSignal( "Disconnected" )

	// Until the player's persistent data has arrived every read is a default
	while ( !IsPersistentDataReady( player ) )
		wait 0.1

	// InitPersistentDataNow waits for the same thing and updates old data
	wait 0.5

	player.s.rankedConnectTime <- Time()
	Ranked_UpdateUIVars()

	if ( player.GetPersistentVar( "ranked.joinedRankedPlay" ) )
		Ranked_UpdateSeason( player )

	player.SetRank( GetPlayerRankFromGems( player ) )

	local chipOn = player.GetPersistentVar( "ranked.isPlayingRanked" ) && PlayerQualifiedForRanked( player )
	if ( IsLobby() )
		player.SetIsPlayingRanked( chipOn )
	else if ( chipOn )
		Ranked_StartPlaying( player )
}

function GetPlayerRankFromGems( player )
{
	return GetGemsToRank( GetPlayerTotalCompletedGems( player ) )
}

function Ranked_StartPlaying( player )
{
	if ( player.IsPlayingRanked() || file.finished || !Ranked_MatchCounts() || TooLateForRanked() )
		return

	player.SetIsPlayingRanked( true )
	player.s.ranked <- {
		points = {}		// contType -> contribution from score events
		deaths = 0
		titanDamage = 0.0
		playedAtStart = Ranked_GetPlayedSeconds()
		lastPerformance = null
	}

	if ( file.started )
		Ranked_TurnChipOn( player )
}

// The Rank Chip comes on in the player's HUD and announces itself
function Ranked_TurnChipOn( player )
{
	Remote.CallFunction_NonReplay( player, "ServerCallback_RankedPlayEnabled" )
	Ranked_SendPerformance( player )
}

function Ranked_IsPlaying( player )
{
	return IsValid( player ) && ( "ranked" in player.s ) && player.IsPlayingRanked()
}

function Ranked_SendPerformance( player )
{
	local performance = Ranked_GetPerformance( player )
	if ( player.s.ranked.lastPerformance != null && abs( performance - player.s.ranked.lastPerformance ) < 0.5 )
		return

	player.s.ranked.lastPerformance = performance
	Remote.CallFunction_Replay( player, "SCB_SetUserPerformance", performance )
}

//---------------------------------------------------------
// Client commands
//---------------------------------------------------------

// The player read the Ranked Play letter and joined
function ClientCommand_JoinRankedPlay( player, ... )
{
	if ( !PlayerQualifiedForRanked( player ) || player.GetPersistentVar( "ranked.joinedRankedPlay" ) )
		return true

	player.SetPersistentVar( "ranked.joinedRankedPlay", true )
	Ranked_UpdateSeason( player )
	return true
}

function ClientCommand_ViewRankedIntro( player, ... )
{
	player.SetPersistentVar( "ranked.viewedRankedPlayIntro", true )
	return true
}

function ClientCommand_SetPlayRankedOn( player, ... )
{
	if ( !IsLobby() || !PlayerQualifiedForRanked( player ) || !player.GetPersistentVar( "ranked.joinedRankedPlay" ) )
		return true

	player.SetPersistentVar( "ranked.isPlayingRanked", true )
	player.SetIsPlayingRanked( true )
	return true
}

function ClientCommand_SetPlayRankedOff( player, ... )
{
	if ( !IsLobby() )
		return true

	player.SetPersistentVar( "ranked.isPlayingRanked", false )
	player.SetIsPlayingRanked( false )
	return true
}

// The in-match menu's Rank Chip button, offered for a short time after loading into the match
function ClientCommand_SetPlayRankedOnInGame( player, ... )
{
	if ( !( "rankedConnectTime" in player.s ) || Time() - player.s.rankedConnectTime > RANKED_IN_MATCH_ENABLE_SECONDS )
		return true

	if ( !PlayerQualifiedForRanked( player ) || !player.GetPersistentVar( "ranked.joinedRankedPlay" ) )
		return true

	player.SetPersistentVar( "ranked.isPlayingRanked", true )
	Ranked_StartPlaying( player )
	return true
}

//---------------------------------------------------------
// The match
//---------------------------------------------------------

function Ranked_GetPlayedSeconds()
{
	if ( file.playingSince == null )
		return file.playedSeconds

	return file.playedSeconds + Time() - file.playingSince
}

function Ranked_StartClock()
{
	if ( file.playingSince != null || file.finished )
		return

	file.playingSince = Time()
	if ( file.started )
		return

	file.started = true
	Ranked_UpdateUIVars()
	foreach ( player in GetPlayerArray() )
	{
		if ( Ranked_IsPlaying( player ) )
			Ranked_TurnChipOn( player )
	}

	thread Ranked_PerformanceThink()
}

function Ranked_StopClock()
{
	if ( file.playingSince == null )
		return

	file.playedSeconds += Time() - file.playingSince
	file.playingSince = null
}

function Ranked_PerformanceThink()
{
	// A match the server never counted (campaign, addons, overrides) is only reported when it ends
	local counted = Ranked_GetServerIneligibleReason() == null
	local wasTooLate = false
	while ( !file.finished )
	{
		wait RANKED_PERFORMANCE_UPDATE_INTERVAL

		if ( file.finished )
			return

		local reason = Ranked_GetServerIneligibleReason()
		if ( reason == null )
		{
			counted = true
		}
		else if ( counted )
		{
			Ranked_VoidMatch( reason )
			return
		}

		local tooLate = TooLateForRanked()
		if ( tooLate != wasTooLate )
		{
			wasTooLate = tooLate
			Ranked_UpdateUIVars()
		}

		foreach ( player in GetPlayerArray() )
		{
			if ( Ranked_IsPlaying( player ) )
				Ranked_SendPerformance( player )
		}
	}
}

// Something made the server stop counting Ranked Play during the match (sv_cheats): nothing of it counts
function Ranked_VoidMatch( reason )
{
	file.voidReason = reason
	Ranked_UpdateUIVars()
	printt( "[ranked] the match no longer counts for Ranked Play:", reason )

	foreach ( player in GetPlayerArray() )
	{
		if ( Ranked_IsPlaying( player ) )
			SendChatMsg( player, 0, "Ranked Play does not count this match: " + reason + "." )
	}
}

function Leagues_OnScoreEvent( player, event, pointValue )
{
	if ( file.playingSince == null || !Ranked_IsPlaying( player ) )
		return

	local contType = null
	local scoreNames = GetContributionScoreNames()
	local xpTypes = GetContributionXpTypes()
	local name = event.GetName()
	local xpType = event.GetXPType()

	if ( name in scoreNames )
		contType = scoreNames[ name ]
	else if ( xpType in xpTypes )
		contType = xpTypes[ xpType ]

	// Assault and defense come from the player's score (Ranked_GetContributions)
	if ( contType == null || contType == eRankedContributionType.ASSAULT || contType == eRankedContributionType.DEFENSE )
		return

	local values = GetRankedModeValues()
	if ( "eventPoints" in values && contType in values.eventPoints )
		pointValue = values.eventPoints[ contType ]

	local points = player.s.ranked.points
	if ( !( contType in points ) )
		points[ contType ] <- 0
	points[ contType ] += pointValue
}

function Ranked_OnPlayerDeath( player, damageInfo )
{
	if ( file.playingSince != null && Ranked_IsPlaying( player ) )
		player.s.ranked.deaths++
}

function Ranked_OnTitanDamaged( ent, damageInfo )
{
	if ( file.playingSince == null || !ent.IsTitan() )
		return

	local attacker = damageInfo.GetAttacker()
	if ( !IsValid( attacker ) || !attacker.IsPlayer() || attacker.GetTeam() == ent.GetTeam() || !Ranked_IsPlaying( attacker ) )
		return

	attacker.s.ranked.titanDamage += damageInfo.GetDamage()
}

// The player's contribution so far, in the order of the game mode's contribution mapping (GetContributionMapping)
function Ranked_GetContributions( player )
{
	local ranked = player.s.ranked
	local values = GetRankedModeValues()
	local pointsPerAssault = ( "pointsPerAssault" in values ) ? values.pointsPerAssault : 1
	local contributions = []

	foreach ( contType in GetContributionMapping() )
	{
		switch ( contType )
		{
			case eRankedContributionType.ASSAULT:
				contributions.append( ( player.GetAssaultScore() * pointsPerAssault ).tointeger() )
				break

			case eRankedContributionType.DEFENSE:
				contributions.append( player.GetDefenseScore() )
				break

			case eRankedContributionType.LOSS_PILOT_DEATH:
				contributions.append( -ranked.deaths * values.deathPenalty )
				break

			case eRankedContributionType.DAMAGED_TITAN:
				contributions.append( ( ranked.titanDamage * values.pointsPerTitanDamage ).tointeger() )
				break

			default:
				contributions.append( ( contType in ranked.points ) ? ranked.points[ contType ] : 0 )
				break
		}
	}

	return contributions
}

function Ranked_GetMinutesPresent( player )
{
	return ( Ranked_GetPlayedSeconds() - player.s.ranked.playedAtStart ) / 60.0
}

// Contribution rate, before the win or loss
function Ranked_GetPerformance( player )
{
	local total = 0
	foreach ( points in Ranked_GetContributions( player ) )
		total += points

	local minutes = max( Ranked_GetMinutesPresent( player ), RANKED_MIN_MINUTES )
	local performance = 100.0 * max( total, 0 ) / minutes / GetRankedModeValues().par
	return min( performance, RANKED_MAX_PERFORMANCE )
}

//---------------------------------------------------------
// The end of the match
//---------------------------------------------------------

// At the start of the postmatch, before the end-of-game scoreboard is saved
function Ranked_FinishMatch()
{
	if ( !level.rankedPlayEnabled || !file.started || file.finished )
		return

	file.finished = true
	Ranked_StopClock()

	local reason = file.voidReason != null ? file.voidReason : Ranked_GetServerIneligibleReason()
	if ( reason != null )
	{
		printt( "[ranked] the match does not count for Ranked Play:", reason )
		return
	}

	local matchSeconds = Ranked_GetPlayedSeconds()
	local players = GetPlayerArray()

	local humans = {}
	local humanCount = 0
	foreach ( player in players )
	{
		if ( player.IsBot() )
			continue

		local team = player.GetTeam()
		humans[ team ] <- ( team in humans ? humans[ team ] : 0 ) + 1
		humanCount++
	}
	// Free for all and the multi team modes have no IMC and Militia: as many humans in the match as two teams need
	local lowPlayerCount
	if ( IsFFABased() || IsMultiTeamMode() )
		lowPlayerCount = humanCount < 2 * RANKED_MIN_HUMANS_PER_TEAM
	else
		lowPlayerCount = !( TEAM_IMC in humans ) || !( TEAM_MILITIA in humans ) || humans[ TEAM_IMC ] < RANKED_MIN_HUMANS_PER_TEAM || humans[ TEAM_MILITIA ] < RANKED_MIN_HUMANS_PER_TEAM

	foreach ( player in players )
	{
		if ( !Ranked_IsPlaying( player ) )
			continue

		local performance = Ranked_GetPerformance( player ) * ( 1.0 + Ranked_GetResultModifier( player, players ) )

		local matchValid = "true"
		if ( lowPlayerCount )
			matchValid = "low_player_count"
		else if ( matchSeconds - player.s.ranked.playedAtStart < matchSeconds * RANKED_MIN_TIME_PLAYED_FRACTION )
			matchValid = "low_time_played"

		file.results[ player ] <- performance
		Ranked_RecordMatch( player, performance, matchValid )
	}
}

// The share of the performance the result of the match adds, or takes when negative: RankedWinLossPercent, for the team or
// the place of the player as the game mode's "result" says (mp/_ranked_gamemodes)
function Ranked_GetResultModifier( player, players )
{
	local winLoss = RankedWinLossPercent( GAMETYPE )
	local values = GetRankedModeValues()
	local result = ( "result" in values ) ? values.result : "team"

	if ( result == "team" )
	{
		local winningTeam = GetWinningTeam()
		if ( winningTeam == TEAM_UNASSIGNED )
			return 0.0

		return player.GetTeam() == winningTeam ? winLoss : -winLoss
	}

	// Free for all goes by the place of the player, the multi team modes by the place of his team
	local multiTeam = IsMultiTeamMode()
	if ( multiTeam ? player.GetTeam() == GetWinningTeam() : player == level.winningPlayer )
		return winLoss

	if ( result == "winner" )
		return 0.0

	if ( multiTeam )
	{
		local teams = []
		foreach ( team in GetMultiTeams() )
		{
			if ( GetPlayerArrayOfTeam( team ).len() > 0 )
				teams.append( team )
		}

		return Ranked_GetPlacementModifier( Ranked_GetTeamPlace( player.GetTeam(), teams ), teams.len(), winLoss )
	}

	return Ranked_GetPlacementModifier( Ranked_GetPlace( player, players ), players.len(), winLoss )
}

// 1 for the first player in the scoreboard order; players tied in it share the better place
function Ranked_GetPlace( player, players )
{
	local compare = GetScoreboardCompareFunc()
	local place = 1
	foreach ( other in players )
	{
		if ( compare( other, player ) < 0 )
			place++
	}

	return place
}

// 1 for the team with the highest score; teams tied in score share the better place
function Ranked_GetTeamPlace( team, teams )
{
	local score = GameRules.GetTeamScore( team )
	local place = 1
	foreach ( other in teams )
	{
		if ( GameRules.GetTeamScore( other ) > score )
			place++
	}

	return place
}

// "placement" for a player or a team that did not win: half the win for the top third of the players or teams, half the
// loss for the bottom third
function Ranked_GetPlacementModifier( place, count, winLoss )
{
	local third = count / 3
	if ( place <= third )
		return winLoss / 2

	if ( place > count - third )
		return -winLoss / 2

	return 0.0
}

function Ranked_RecordMatch( player, performance, matchValid )
{
	local contributions = Ranked_GetContributions( player )
	local contributionCount = PersistenceGetArrayCount( "ranked.contributionPoints" )
	for ( local i = 0; i < contributionCount; i++ )
		player.SetPersistentVar( "ranked.contributionPoints[" + i + "]", i < contributions.len() ? contributions[ i ] : 0 )

	player.SetPersistentVar( "ranked.matchValid", matchValid )
	player.SetPersistentVar( "ranked.matchGameMode", GAMETYPE )

	// The battlemarks before the match, for the end-of-game screen: the last one won and the ones the match could win
	local oldCount = GetPlayerTotalCompletedGems( player )
	local maxGems = GetMaxGems()
	player.SetPersistentVar( "ranked.previousGemCount", oldCount )
	local previousCount = PersistenceGetArrayCount( "ranked.previousGems" )
	for ( local i = 0; i < previousCount; i++ )
	{
		local index = oldCount - 1 + i
		local inRange = index >= 0 && index < maxGems
		local state = inRange ? GetPlayerGemState( player, index ) : null
		player.SetPersistentVar( "ranked.previousGems[" + i + "].gemState", state != null ? state : "gem_undefeated" )
		player.SetPersistentVar( "ranked.previousGems[" + i + "].gemScore", inRange ? GetPlayerGemScore( player, index ) : 0.0 )
	}

	local totals = 0
	foreach ( points in contributions )
		totals += points
	printt( "[ranked]", GAMETYPE, player.GetPlayerName(), "minutes", format( "%.1f", Ranked_GetMinutesPresent( player ) ),
		"contribution", totals, "per category", ArrayToString( contributions ), "performance", format( "%.1f", performance ), matchValid )

	if ( matchValid != "true" )
		return

	// A new season may have started during the match
	Ranked_UpdateSeason( player )

	local won = 0
	foreach ( goal in GetPerformanceReqForGem( oldCount ) )
	{
		if ( performance >= goal )
			won++
	}
	won = min( won, maxGems - oldCount )

	local newCount = oldCount
	if ( won > 0 )
	{
		// Winning a battlemark repairs the last one
		if ( oldCount > 0 )
			player.SetPersistentVar( "ranked.gems[" + ( oldCount - 1 ) + "].gemState", "gem_captured" )

		for ( local i = oldCount; i < oldCount + won; i++ )
		{
			player.SetPersistentVar( "ranked.gems[" + i + "].gemState", "gem_captured" )
			player.SetPersistentVar( "ranked.gems[" + i + "].gemScore", performance )
		}
		newCount += won
	}
	else if ( oldCount > 0 )
	{
		// Missing the first goal damages the last battlemark, or loses it when it is damaged already
		local last = oldCount - 1
		if ( GetPlayerGemState( player, last ) == "gem_captured" && !RankedAlwaysLoseGem() )
		{
			player.SetPersistentVar( "ranked.gems[" + last + "].gemState", "gem_damaged" )
		}
		else
		{
			player.SetPersistentVar( "ranked.gems[" + last + "].gemState", "gem_lost" )
			player.SetPersistentVar( "ranked.gems[" + last + "].gemScore", 0.0 )
			newCount--
		}
	}

	local rank = GetGemsToRank( newCount )
	player.SetRank( rank )
	player.SetPersistentVar( "ranked.currentRank", rank )

	player.SetPersistentVar( "ranked.currentSeason.gamesPlayed", player.GetPersistentVar( "ranked.currentSeason.gamesPlayed" ) + 1 )
	player.SetPersistentVar( "ranked.currentSeason.rank", rank )
	if ( performance > player.GetPersistentVar( "ranked.currentSeason.bestRating" ) )
		player.SetPersistentVar( "ranked.currentSeason.bestRating", performance )
	if ( rank > player.GetPersistentVar( "ranked.currentSeason.bestRank" ) )
		player.SetPersistentVar( "ranked.currentSeason.bestRank", rank )
	SetRankGraphFrom( player, GetSeasonGraphIndex(), newCount )

	// "Going Pro" and "Stay Gold"
	player.SetPersistentVar( "cu8achievement.ach_rankedGamesPlayed", player.GetPersistentVar( "cu8achievement.ach_rankedGamesPlayed" ) + 1 )
	player.SetPersistentVar( "cu8achievement.ach_battlemarksEarned", player.GetPersistentVar( "cu8achievement.ach_battlemarksEarned" ) + won )
	Achievements_Check( player, "ach_going_pro" )
	Achievements_Check( player, "ach_stay_gold" )
}

function ArrayToString( array )
{
	local text = "["
	foreach ( i, value in array )
		text += ( i > 0 ? " " : "" ) + value
	return text + "]"
}

// The end-of-game scoreboard shows the Ranked Play page to the players the match counted for (with the reason when it
// was not valid for them)
function Ranked_PlayedMatch( player )
{
	return player in file.results
}

function Ranked_GetScoreboardRank( player )
{
	return PlayerPlayingRanked( player ) ? GetPlayerRank( player ) : 0
}

function Ranked_GetMatchPerformance( player )
{
	return ( player in file.results ) ? file.results[ player ] : 0.0
}

//---------------------------------------------------------
// Seasons
//---------------------------------------------------------

function GetSeasonGraphIndex()
{
	local count = PersistenceGetArrayCount( "ranked.currentSeason.rankGraph" )
	local start = GetCurrentSeasonStartTime()
	local length = GetCurrentSeasonEndTime() - start
	return clamp( ( ( Daily_GetCurrentTime() - start ) * count / length ).tointeger(), 0, count - 1 )
}

// The season graph holds the battlemark count over the season; points from the index on take the count until a later
// match sets them again
function SetRankGraphFrom( player, index, gems )
{
	local count = PersistenceGetArrayCount( "ranked.currentSeason.rankGraph" )
	for ( local i = index; i < count; i++ )
	{
		local var = "ranked.currentSeason.rankGraph[" + i + "]"
		if ( player.GetPersistentVar( var ) != gems )
			player.SetPersistentVar( var, gems )
	}
}

// Starts the current season for the player when his data is of another one. A season he played goes to the season
// history, and he loses RANKED_SEASON_SETBACK_GEMS battlemarks.
function Ranked_UpdateSeason( player )
{
	local season = GetRankedSeason()
	local playerSeason = player.GetPersistentVar( "ranked.currentSeason.season" )
	if ( playerSeason == season )
		return

	if ( playerSeason != RANKED_INVALID_SEASON && player.GetPersistentVar( "ranked.currentSeason.gamesPlayed" ) > 0 )
	{
		local historyCount = PersistenceGetArrayCount( "ranked.seasonHistory" )
		local used = 0
		while ( used < historyCount && player.GetPersistentVar( "ranked.seasonHistory[" + used + "].season" ) != RANKED_INVALID_SEASON )
			used++

		for ( local i = min( used, historyCount - 1 ); i > 0; i-- )
			CopySeason( player, "ranked.seasonHistory[" + ( i - 1 ) + "]", "ranked.seasonHistory[" + i + "]" )
		CopySeason( player, "ranked.currentSeason", "ranked.seasonHistory[0]" )
		player.SetPersistentVar( "ranked.showSeasonEndDialog", true )
	}

	local oldCount = GetPlayerTotalCompletedGems( player )
	local newCount = playerSeason == RANKED_INVALID_SEASON ? oldCount : max( 0, oldCount - RANKED_SEASON_SETBACK_GEMS )
	for ( local i = newCount; i < oldCount; i++ )
	{
		player.SetPersistentVar( "ranked.gems[" + i + "].gemState", "gem_undefeated" )
		player.SetPersistentVar( "ranked.gems[" + i + "].gemScore", 0.0 )
	}

	local rank = GetGemsToRank( newCount )
	player.SetRank( rank )
	player.SetPersistentVar( "ranked.currentRank", rank )
	player.SetPersistentVar( "ranked.previousGemCount", newCount )

	player.SetPersistentVar( "ranked.currentSeason.season", season )
	player.SetPersistentVar( "ranked.currentSeason.seasonStartTime", GetCurrentSeasonStartTime() )
	player.SetPersistentVar( "ranked.currentSeason.seasonEndTime", GetCurrentSeasonEndTime() )
	player.SetPersistentVar( "ranked.currentSeason.rank", rank )
	player.SetPersistentVar( "ranked.currentSeason.gamesPlayed", 0 )
	player.SetPersistentVar( "ranked.currentSeason.bestRating", 0.0 )
	player.SetPersistentVar( "ranked.currentSeason.bestRank", rank )
	SetRankGraphFrom( player, 0, newCount )

	printt( "[ranked]", player.GetPlayerName(), "season", season, "battlemarks", oldCount, "->", newCount )
}

function CopySeason( player, from, to )
{
	foreach ( key in [ "season", "seasonStartTime", "seasonEndTime", "rank", "gamesPlayed", "bestRating", "bestRank" ] )
		player.SetPersistentVar( to + "." + key, player.GetPersistentVar( from + "." + key ) )

	local count = PersistenceGetArrayCount( "ranked.currentSeason.rankGraph" )
	for ( local i = 0; i < count; i++ )
		player.SetPersistentVar( to + ".rankGraph[" + i + "]", player.GetPersistentVar( from + ".rankGraph[" + i + "]" ) )
}
