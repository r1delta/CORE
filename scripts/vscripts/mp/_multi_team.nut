// What the multi team modes have in common: Fireteam (mp/_gamemode_fireteam, four teams of three and a neutral AI force) and
// Wingman FFA (mp/_gamemode_wingman_ffa, eight teams of two). Each mode script includes this file.
//
// The players are on the teams of GetMultiTeams(), TEAM_SURVIVAL0 and up. Those team numbers are enemies of each other and of
// TEAM_SPECTRE in the engine, a spawn point belongs to none of them (mp/spawn.nut) and the stock spawn rating already counts
// every other team as the enemy, so this file only has to:
//  - put a connecting player on a team,
//  - start each team together at its own place at the beginning of the match,
//  - keep the team scores and name the winner (mp/_gamestate.nut asks the functions below),
//  - keep the two sided intro and epilogue out (the evac is off in EvacEnabled()).

const MULTI_TEAM_START_POINT_HOLD_TIME = 10.0	// seconds a start point stays kept for the player it was given to
const MULTI_TEAM_LEAD_CHANGE_VO_PROGRESS = 25	// match progress below which nobody is told about a change of lead, as the stock score swap lines
const MULTI_TEAM_LEAD_CHANGE_VO_DEBOUNCE = 10.0

function main()
{
	Globalize( MultiTeam_IsPlayerTeam )
	Globalize( MultiTeam_AddTeamScore )
	Globalize( MultiTeam_GetLeadingTeam )
	Globalize( MultiTeam_GetBestOtherTeam )
	Globalize( MultiTeam_ScoreLimitComplete )
	Globalize( MultiTeam_TimeLimitComplete )
	Globalize( MultiTeam_GetMatchProgress_Score )
	Globalize( MultiTeam_FindStartSpawnPoint )
	Globalize( MultiTeam_RestoreLobbyTeams )

	file.teams <- GetMultiTeams()
	file.teamSize <- GetMultiTeamSize()

	file.startAnchorsChosen <- false
	file.startAnchors <- {}			// team -> origin the team starts around
	file.startPointsTaken <- {}		// spawn point -> time it was given to a player at the start

	// the bodies of Fireteam's Spectre factions. The settings do not give the name of their first person arms to script.
	foreach ( team in file.teams )
	{
		local faction = GAMETYPE == FIRETEAM ? GetFireteamFaction( team ) : null
		if ( faction != null && faction.playerSettings != null )
			PrecacheModel( GetPlayerSettingsFieldForClassName( faction.playerSettings, "bodymodel_imc" ) )
	}

	AddCallback_OnClientConnected( MultiTeam_OnClientConnected )
	AddCallback_OnPlayerRespawned( MultiTeam_OnPlayerRespawned )
	AddCallback_OnPilotBecomesTitan( MultiTeam_OnPilotBecomesTitan )
	GM_SetMatchProgressAnnounceFunc( MultiTeam_MatchProgressAnnouncement )

	// respawns: the generic rating, as Free For All. It prefers points away from enemies, and the engine side of it
	// ( CalculateRating, IsVisibleToEnemies ) takes every team but the player's own as the enemy.
	level.spawnRatingFunc_Pilot = RateSpawnpoint_Generic
	level.spawnRatingFunc_Generic = RateSpawnpoint_Generic
}

function EntitiesDidLoad()
{
	// the playlists of these modes have classic_mp 0 and no intro at all. Private Match has classic_mp 1.
	if ( GetClassicMPMode() )
		thread MultiTeam_RemoveDropshipIntro()
}

// The dropship intro of a classic_mp playlist carries the IMC and the Militia. As mp/_free_for_all: remove its spawn points
// and cancel the intro that _gamestate set up at EntitiesDidLoad, so the prematch spawns nobody into it.
function MultiTeam_RemoveDropshipIntro()
{
	wait 0.1 // extra buffer for maps creating spawns from script

	KillAllEntitiesOfType( "info_spawnpoint_dropship" )
	KillAllEntitiesOfType( "info_spawnpoint_dropship_start" )
	level.dropship_start_spawns.clear()
	level.canStillSpawnIntoIntro <- false
}


/*************************************************************
	Teams
*************************************************************/

function MultiTeam_IsPlayerTeam( team )
{
	return ArrayContains( file.teams, team )
}

function MultiTeam_GetTeamPlayerCount( team, exceptPlayer = null )
{
	local count = 0
	foreach ( player in GetPlayerArrayOfTeam( team ) )
	{
		if ( player != exceptPlayer )
			count++
	}

	return count
}

// The first team with room. When every team is full (more players than the mode has places), the team with the fewest players.
function MultiTeam_PickTeamForPlayer( player )
{
	local smallestTeam = null
	local smallestCount = null

	foreach ( team in file.teams )
	{
		local count = MultiTeam_GetTeamPlayerCount( team, player )
		if ( count < file.teamSize )
			return team

		if ( smallestCount == null || count < smallestCount )
		{
			smallestTeam = team
			smallestCount = count
		}
	}

	return smallestTeam
}

// Players come from the lobby on the IMC or the Militia. A player who picked a team in the private match lobby gets it
// (GetMultiTeamLobbyPick) if it has room; the others fill the teams in the order they connect. Nobody is moved after that:
// ShouldAutoBalancePlayer() refuses the autobalance and the team switch command in these modes.
function MultiTeam_OnClientConnected( player )
{
	local team = player.GetTeam()

	// a player who is already on one of the mode's teams keeps it if it has room for him
	if ( !MultiTeam_IsPlayerTeam( team ) || MultiTeam_GetTeamPlayerCount( team, player ) >= file.teamSize )
	{
		if ( team == TEAM_IMC || team == TEAM_MILITIA )
			player.s.multiTeamLobbyTeam <- team

		local newTeam = GetMultiTeamLobbyPick( player )
		if ( newTeam == null || !MultiTeam_IsPlayerTeam( newTeam ) || MultiTeam_GetTeamPlayerCount( newTeam, player ) >= file.teamSize )
			newTeam = MultiTeam_PickTeamForPlayer( player )

		player.SetTeam( newTeam )

		// the objective of the new team, if it has one. The player got the one of his lobby team before this callback.
		ClearPlayerActiveObjective( player )
		SetCurrentTeamObjectiveForPlayer( player )
	}

	// CodeCallback_OnClientConnectionCompleted decided this for the lobby team, which has no score
	if ( !player.IsBot() && !player.s.hasMatchLossProtection && MultiTeam_ShouldPlayerHaveLossProtection( player ) )
	{
		player.s.hasMatchLossProtection = true
		Remote.CallFunction_NonReplay( player, "ServerCallback_GiveMatchLossProtection" )
	}
}

// Fireteam's Spectre factions (GetFireteamFaction): a player of one has the faction's player settings in place of his
// loadout's, a Spectre's body and first person arms with everything else a Pilot's. As the Spectre Camo burn card does it:
// the Pilot he is now, and the Pilot he becomes again when he leaves a Titan.
function MultiTeam_OnPlayerRespawned( player )
{
	local faction = GAMETYPE == FIRETEAM ? GetFireteamFaction( player.GetTeam() ) : null
	if ( faction == null || faction.playerSettings == null )
		return

	player.SetPlayerPilotSettings( faction.playerSettings )
	if ( !player.IsTitan() )
		player.SetPlayerSettings( faction.playerSettings )
}

// Fireteam's Delta Squad and Kodai: the Titan's arms of the first person view in the faction's livery
// (GetFireteamFaction). The Titan's settings have just given the first person proxy their arms with the IMC's skin.
function MultiTeam_OnPilotBecomesTitan( player, titan )
{
	local faction = GAMETYPE == FIRETEAM ? GetFireteamFaction( player.GetTeam() ) : null
	if ( faction == null || faction.titanArmsSkin == null )
		return

	local proxy = player.GetFirstPersonProxy()
	if ( !IsValid( proxy ) )
		return

	local model = proxy.GetModelName().tolower()
	foreach ( arms in [ "atlaspov.mdl", "ogrepov.mdl", "stryderpov.mdl" ] )
	{
		if ( model.find( arms ) != null )
			proxy.SetSkin( faction.titanArmsSkin )
	}
}

// Called by GameRules_EndMatch() right before the level changes. A player takes his team number along to the next level,
// as he brought his lobby team into this one, and the lobby and the other modes only know the IMC and the Militia: everyone
// goes back to the team he came with, or to the smaller of the two.
function MultiTeam_RestoreLobbyTeams()
{
	foreach ( player in GetPlayerArray() )
	{
		if ( !MultiTeam_IsPlayerTeam( player.GetTeam() ) )
			continue

		local team
		if ( "multiTeamLobbyTeam" in player.s )
			team = player.s.multiTeamLobbyTeam
		else
			team = GetTeamPlayerCount( TEAM_IMC ) <= GetTeamPlayerCount( TEAM_MILITIA ) ? TEAM_IMC : TEAM_MILITIA

		player.SetTeam( team )
	}
}

// As ShouldPlayerHaveLossProtection(): joining late on a team that is behind
function MultiTeam_ShouldPlayerHaveLossProtection( player )
{
	if ( level.nv.matchProgress < 50 )
		return false

	local team = player.GetTeam()
	return GameRules.GetTeamScore( team ) < GameRules.GetTeamScore( MultiTeam_GetBestOtherTeam( team ) )
}


/*************************************************************
	Team score and winner
*************************************************************/

// Adds points to a team. CGameScore.AddTeamScore() is not used for these teams: it reads "the other team" for its lead
// change lines, which is TEAM_SPECTRE for every one of them. What it does besides is done here the same way: nothing scores
// outside the match or once a team has reached the limit, the score is clamped to the limit, and GameScore remembers the
// first team to reach it.
function MultiTeam_AddTeamScore( team, points )
{
	Assert( MultiTeam_IsPlayerTeam( team ), "Team " + team + " is not a team of this mode" )
	Assert( points > 0 )

	if ( GameScore.GetFirstToScoreLimit() )
		return

	if ( !GamePlayingOrSuddenDeath() )
		return

	local previousLeader = MultiTeam_GetLeadingTeam()

	local newScore = GameRules.GetTeamScore( team ) + points
	local scoreLimit = GameScore.GetScoreLimit()
	if ( scoreLimit )
		newScore = min( newScore, scoreLimit )

	GameScore.SetTeamScore( team, newScore )

	if ( previousLeader != team && MultiTeam_GetLeadingTeam() == team )
		MultiTeam_LeadChangeVO( team, previousLeader )
}

// The team that took the lead alone and the team that had it hear the stock score swap lines
function MultiTeam_LeadChangeVO( newLeader, previousLeader )
{
	if ( GetMatchProgress() < MULTI_TEAM_LEAD_CHANGE_VO_PROGRESS )
		return

	if ( Time() - level.lastScoreSwapVOTime < MULTI_TEAM_LEAD_CHANGE_VO_DEBOUNCE )
		return

	level.lastScoreSwapVOTime = Time()

	PlayConversationToTeam( "PullAhead", newLeader )
	if ( previousLeader != TEAM_UNASSIGNED )
		PlayConversationToTeam( "FallBehind", previousLeader )
}

// The team with the highest score among the teams that have players, TEAM_UNASSIGNED when the best score is shared
function MultiTeam_GetLeadingTeam()
{
	local leadingTeam = TEAM_UNASSIGNED
	local bestScore = -1

	foreach ( team in file.teams )
	{
		if ( MultiTeam_GetTeamPlayerCount( team ) == 0 )
			continue

		local score = GameRules.GetTeamScore( team )
		if ( score > bestScore )
		{
			leadingTeam = team
			bestScore = score
		}
		else if ( score == bestScore )
		{
			leadingTeam = TEAM_UNASSIGNED
		}
	}

	return leadingTeam
}

// The best of the other teams: the highest score among those that have players (the lowest team number on a tie). When no
// other team has players, the first other team.
function MultiTeam_GetBestOtherTeam( team )
{
	local bestTeam = null
	local bestScore = -1
	local firstOtherTeam = null

	foreach ( otherTeam in file.teams )
	{
		if ( otherTeam == team )
			continue

		if ( firstOtherTeam == null )
			firstOtherTeam = otherTeam

		if ( MultiTeam_GetTeamPlayerCount( otherTeam ) == 0 )
			continue

		local score = GameRules.GetTeamScore( otherTeam )
		if ( score > bestScore )
		{
			bestTeam = otherTeam
			bestScore = score
		}
	}

	if ( bestTeam == null )
		return firstOtherTeam

	return bestTeam
}

// Called by ScoreLimit_Complete() every frame of the Playing state: the team that reached the score limit wins
function MultiTeam_ScoreLimitComplete( scoreLimit )
{
	local winningTeam = null
	local winningScore = -1

	foreach ( team in file.teams )
	{
		local score = GameRules.GetTeamScore( team )
		if ( score >= scoreLimit && score > winningScore )
		{
			winningTeam = team
			winningScore = score
		}
	}

	if ( winningTeam == null )
		return false

	// nothing scores after the first team reached the limit, see MultiTeam_AddTeamScore, so that team is the only one there
	local firstTeam = GameScore.GetFirstToScoreLimit()
	if ( firstTeam && MultiTeam_IsPlayerTeam( firstTeam ) && GameRules.GetTeamScore( firstTeam ) >= scoreLimit )
		winningTeam = firstTeam

	SetWinLossReasons( "#GAMEMODE_SCORE_LIMIT_REACHED", "#GAMEMODE_SCORE_LIMIT_REACHED" )
	SetWinner( winningTeam )
	return true
}

// Called by TimeLimit_Complete() when the time is up: the team ahead wins, a tie between the leaders is a draw
function MultiTeam_TimeLimitComplete()
{
	SetWinLossReasons( "#GAMEMODE_TIME_LIMIT_REACHED", "#GAMEMODE_TIME_LIMIT_REACHED" )
	SetWinner( MultiTeam_GetLeadingTeam() )
}

// Called by GetMatchProgress_Score(): percent of the score limit the given team has, or the team that has the most
function MultiTeam_GetMatchProgress_Score( team = null )
{
	local scoreLimit = GetScoreLimit_FromPlaylist()
	if ( !scoreLimit )
		return 0.0

	local bestScore = 0
	foreach ( multiTeam in file.teams )
	{
		if ( team != null && team != multiTeam )
			continue

		local score = GameRules.GetTeamScore( multiTeam )
		if ( score > bestScore )
			bestScore = score
	}

	return ( bestScore.tofloat() / scoreLimit.tofloat() ) * 100.0
}

// Replaces DefaultMatchProgressionAnnouncement(), which tells one winning and one losing team how the match stands. Here
// the leading team hears how far ahead of the second it is, and every other team how far behind the leader it is.
function MultiTeam_MatchProgressAnnouncement( progression )
{
	local leadingTeam = MultiTeam_GetLeadingTeam()

	if ( leadingTeam == TEAM_UNASSIGNED || GameRules.GetTeamScore( leadingTeam ) <= 0 )
		return

	if ( progression < level.nextMatchProgressAnnouncementLevel )
		return

	local matchProgressState

	if ( progression >= MATCH_PROGRESS_LATE )
		matchProgressState = "MatchLate"
	else if ( progression >= MATCH_PROGRESS_MID )
		matchProgressState = "MatchMid"
	else
		matchProgressState = "MatchEarly"

	local leadingScore = GameRules.GetTeamScore( leadingTeam )
	local secondScore = GameRules.GetTeamScore( MultiTeam_GetBestOtherTeam( leadingTeam ) )

	foreach ( team in file.teams )
	{
		local isLeader = team == leadingTeam
		local scoreRatio = MultiTeam_GetScoreRatio( leadingScore, isLeader ? secondScore : GameRules.GetTeamScore( team ) )

		local announcement
		if ( scoreRatio >= 0.95 )
			announcement = "CloseScore" + matchProgressState
		else if ( scoreRatio <= 0.75 )
			announcement = ( isLeader ? "WinningScoreBigMargin" : "LosingScoreBigMargin" ) + matchProgressState
		else
			announcement = ( isLeader ? "WinningScoreSmallMargin" : "LosingScoreSmallMargin" ) + matchProgressState

		PlayConversationToTeam( announcement, team )
	}

	// the next level to announce at, as DefaultMatchProgressionAnnouncement()
	foreach ( matchProgressThreshold in MATCH_PROGRESS_THRESHOLDS )
	{
		if ( level.nextMatchProgressAnnouncementLevel < matchProgressThreshold )
		{
			level.nextMatchProgressAnnouncementLevel = matchProgressThreshold
			break
		}
	}
}

// How close the team behind is to the team ahead, 1.0 for level. As SetMatchProgressAnnouncements(): the greater of the
// ratio of the two scores and the ratio of what the two still need to reach the score limit.
function MultiTeam_GetScoreRatio( aheadScore, behindScore )
{
	local scoreRatio = behindScore.tofloat() / aheadScore

	local scoreLimit = GetScoreLimit_FromPlaylist()
	if ( scoreLimit > behindScore )
	{
		local scoreNeededRatio = ( scoreLimit - aheadScore ).tofloat() / ( scoreLimit - behindScore )
		if ( scoreNeededRatio > scoreRatio )
			scoreRatio = scoreNeededRatio
	}

	return scoreRatio
}


/*************************************************************
	Start positions
*************************************************************/

// Called by FindStartSpawnPoint() for a Pilot. The maps have start points for the IMC and the Militia only, so each team
// gets a place of its own among the Pilot spawn points of the whole map ( MultiTeam_ChooseStartAnchors ) and its members
// start on the free points nearest to it. Only the points that are nearer to this place than to the place of any other team
// are taken, so two teams never start mixed. When they are all taken the player spawns as on a respawn.
function MultiTeam_FindStartSpawnPoint( player, spawnDataIndex )
{
	local team = player.GetTeam()
	local spawnpoints = SpawnPoints_GetPilot()

	if ( !file.startAnchorsChosen )
		MultiTeam_ChooseStartAnchors( spawnpoints )

	if ( !( team in file.startAnchors ) )
		return FindSpawnPoint( player, false, spawnDataIndex )

	// before the match nobody has moved yet, so a point in sight of another team's start is as good as any
	local ignoreVisible = GetGameState() <= eGameState.Prematch
	local time = Time()

	foreach ( spawnpoint in ArrayClosest( spawnpoints, file.startAnchors[ team ] ) )
	{
		if ( MultiTeam_GetNearestStartAnchorTeam( spawnpoint.GetOrigin() ) != team )
			continue

		if ( spawnpoint in file.startPointsTaken && time - file.startPointsTaken[ spawnpoint ] < MULTI_TEAM_START_POINT_HOLD_TIME )
			continue

		if ( !IsSpawnpointValid( spawnpoint, team, ignoreVisible, player ) )
			continue

		file.startPointsTaken[ spawnpoint ] <- time
		spawnpoint.s.lastUsedTime = time
		player.SetLastSpawnPoint( spawnpoint )

		return spawnpoint
	}

	return FindSpawnPoint( player, false, spawnDataIndex )
}

// One place per team, spread over the map by farthest point selection: the first is the Pilot spawn point farthest from the
// middle of all of them, each next one the point farthest from the places chosen so far. The teams get them in random order.
function MultiTeam_ChooseStartAnchors( spawnpoints )
{
	file.startAnchorsChosen = true

	local origins = []
	foreach ( spawnpoint in spawnpoints )
	{
		if ( IsValid( spawnpoint ) )
			origins.append( spawnpoint.GetOrigin() )
	}

	if ( !origins.len() )
		return

	local middle = Vector( 0, 0, 0 )
	foreach ( origin in origins )
		middle += origin
	middle *= 1.0 / origins.len()

	// for every point, the squared distance to the nearest place chosen so far. It starts as the distance to the middle.
	local nearestDistSqr = []
	foreach ( origin in origins )
		nearestDistSqr.append( DistanceSqr( origin, middle ) )

	local anchors = []
	for ( local i = 0; i < file.teams.len(); i++ )
	{
		local farthestIndex = 0
		foreach ( index, distSqr in nearestDistSqr )
		{
			if ( distSqr > nearestDistSqr[ farthestIndex ] )
				farthestIndex = index
		}

		local anchor = origins[ farthestIndex ]
		anchors.append( anchor )

		foreach ( index, origin in origins )
		{
			local distSqr = DistanceSqr( origin, anchor )
			if ( i == 0 || distSqr < nearestDistSqr[ index ] )
				nearestDistSqr[ index ] = distSqr
		}
	}

	ArrayRandomize( anchors )

	foreach ( index, team in file.teams )
		file.startAnchors[ team ] <- anchors[ index ]
}

function MultiTeam_GetNearestStartAnchorTeam( origin )
{
	local nearestTeam = null
	local nearestDistSqr = null

	foreach ( team, anchor in file.startAnchors )
	{
		local distSqr = DistanceSqr( origin, anchor )
		if ( nearestDistSqr == null || distSqr < nearestDistSqr )
		{
			nearestTeam = team
			nearestDistSqr = distSqr
		}
	}

	return nearestTeam
}
