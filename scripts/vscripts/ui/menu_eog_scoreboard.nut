
menu <- null
playerButtonsRegistered <- false
compactLayout <- false
compactLayoutShown <- false
eogTitleStockY <- null

// The player list (ShowPlayerList)
listEntries <- []
listValueNames <- null
listScroll <- 0
listInputRegistered <- false

header_default_color <- [155, 178, 194]
header_highlight_color <- [204, 234, 255]
data_default_color <- [155, 178, 194]
data_highlight_color <- [230, 230, 230]
data_highlight_bg_color_friendly <- [0, 138, 166, 255]
data_highlight_bg_color_enemy <- [156, 71, 6, 255]
data_no_highlight_bg_color <- [0, 0, 0, 0]

// R1Delta: the stock panels WinningPlayer0..8 / LosingPlayer0..8 are used for up to STOCK_LAYOUT_MAX_TEAM players per
// team; two teams of 9 do not fit above the bottom of the frame. Above that the compact panels WinningPlayerCompact0..31 / LosingPlayerCompact0..31 (9-unit rows,
// CopyrightFont, teams side by side) are used.
const MAX_PLAYERS_PER_TEAM = 32
const STOCK_PLAYERS_PER_TEAM = 9
const STOCK_LAYOUT_MAX_TEAM = 8
const EOG_COMPACT_TITLE_Y = 100

// The player list shows its rows in the first of the 18 stock panels: as many as fit above the bottom of the frame. A
// longer list is scrolled through them.
const PLAYER_LIST_ROWS = 16
const PLAYER_LIST_WHEEL_ROWS = 3

function main()
{
	Globalize( OnOpenEOG_Scoreboard )
	Globalize( OnCloseEOG_Scoreboard )
	Globalize( EOGScoreboard_FooterData )

	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_FRIENDLY_PLAYER_EVEN )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_FRIENDLY_PLAYER_ODD )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_FRIENDLY_SLOT )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_ENEMY_PLAYER_EVEN )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_ENEMY_PLAYER_ODD )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_ENEMY_SLOT )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_PILOT_KILLS )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_TITAN_KILLS )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_NPC_KILLS )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_ASSISTS )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_DEATHS )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_SCORE )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_HARDPOINT )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_ASSAULT )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_DEFENSE )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_FLAG_RETURN )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_FLAG_CAPTURE )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_VICTORY_CONTRIBUTION )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_BOMB_PLANTED )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_BOMB_DEFUSED )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_TITAN_DAMAGE )
}

function InitMenu()
{
	Assert( menu != null )

	// Buttons & Background
	SetupEOGMenuCommon( menu )

	uiGlobal.eogScoreboardFocusedButton = null

	if ( !playerButtonsRegistered )
	{
		AddEventHandlerToButtonClass( menu, "BtnEOGScoreboardPlayer", UIE_GET_FOCUS, ScoreboardPlayerButton_GetFocus )
		AddEventHandlerToButtonClass( menu, "BtnEOGScoreboardPlayer", UIE_LOSE_FOCUS, ScoreboardPlayerButton_LoseFocus )
		AddEventHandlerToButtonClass( menu, "BtnEOGScoreboardPlayer", UIE_CLICK, ScoreboardPlayerButton_Click )
		playerButtonsRegistered = true
	}
}

function OnOpenEOG_Scoreboard()
{
	menu = GetMenu( "EOG_Scoreboard" )
	level.currentEOGMenu = menu
	Signal( level, "CancelEOGThreadedNavigation" )

	InitMenu()
	ShowScoreboard()

	EOGOpenGlobal()
	RegisterPlayerListInput()

	if ( compactLayout )
		thread EOGScoreboard_ShowCompactRows()

	//wait 5
	//if ( uiGlobal.activeMenu == GetMenu( "EOG_Scoreboard" ) )
	//	CloseTopMenu()
}

// The layout pass that places the panels of a menu stops after about 1000 visible panels. With 64 compact rows of
// 19 panels each, showing all rows at once left the second team's rows from the 22nd on (text, icons) and the team
// score, team logo and column icons unplaced, and a panel left unplaced stays that way until a pass has fewer
// panels. So each team's rows are placed in a pass of their own: header elements (rows hidden), the Winning rows
// alone, the Losing rows alone, then the Winning rows are shown again (already placed; docs/PLAYERS64.md,
// "End-of-game scoreboard").
function EOGScoreboard_ShowCompactRows()
{
	wait 0.1

	local steps = [
		{ side = "Winning", show = true },
		{ side = "Winning", show = false },
		{ side = "Losing", show = true },
		{ side = "Winning", show = true }
	]

	foreach ( step in steps )
	{
		if ( !compactLayoutShown )
			return

		for ( local i = 0 ; i < MAX_PLAYERS_PER_TEAM ; i++ )
		{
			local panel = GetElem( menu, step.side + "PlayerCompact" + i )
			if ( step.show )
				panel.Show()
			else
				panel.Hide()
		}

		wait 0.1
	}
}

function OnCloseEOG_Scoreboard()
{
	DeregisterPlayerListInput()
	thread EOGCloseGlobal()
}

function ShowScoreboard()
{
	EmitUISound( "EOGSummary.XPBreakdownPopup" )

	local logos = {}
	logos[ TEAM_IMC ] <- "../ui/scoreboard_imc_logo"
	logos[ TEAM_MILITIA ] <- "../ui/scoreboard_mcorp_logo"

	local friendlyTeam = GetPersistentVar( "savedScoreboardData.playerTeam" )
	local enemyTeam = GetEnemyTeam( friendlyTeam )

	local scores = {}
	scores[ TEAM_IMC ] <- GetPersistentVar( "savedScoreboardData.scoreIMC" )
	scores[ TEAM_MILITIA ] <- GetPersistentVar( "savedScoreboardData.scoreMCOR" )
	local savedTeams = EOGGetSavedTeams()
	local showList = savedTeams.len() > 0 || EOGSavedMatchListsEveryPlayer()
	local winningTeam = friendlyTeam
	if ( scores[ TEAM_IMC ] != scores[ TEAM_MILITIA ] )
		winningTeam = scores[ TEAM_IMC ] > scores[ TEAM_MILITIA ] ? TEAM_IMC : TEAM_MILITIA
	local losingTeam = GetEnemyTeam( winningTeam )

	local numPlayers = {}
	numPlayers[ TEAM_IMC ] <- GetPersistentVar( "savedScoreboardData.numPlayersIMC" )
	numPlayers[ TEAM_MILITIA ] <- GetPersistentVar( "savedScoreboardData.numPlayersMCOR" )
	Assert( numPlayers[ winningTeam ] > 0 || numPlayers[ losingTeam ] > 0 )

	local maxTeamPlayers = GetPersistentVar( "savedScoreboardData.maxTeamPlayers" )
	compactLayout = !showList && ( maxTeamPlayers > STOCK_LAYOUT_MAX_TEAM
		|| numPlayers[ winningTeam ] > STOCK_LAYOUT_MAX_TEAM
		|| numPlayers[ losingTeam ] > STOCK_LAYOUT_MAX_TEAM )
	if ( compactLayout != compactLayoutShown )
		SetEOGScoreboardLayout( compactLayout )

	//########################################
	// 			Game mode and map
	//########################################

	local storedModeString = EOGGetSavedGameMode()
	local storedMapString = EOGGetSavedMap()
	if ( storedMapString == null )
		storedMapString = "Dev map"

	local mapName
	if ( GetPersistentVar( "savedScoreboardData.campaign" ) == true )
		mapName = GetCampaignMapDisplayName( storedMapString )
	else
		mapName = GetMapDisplayName( storedMapString )

	local modeName = storedModeString in GAMETYPE_TEXT ? GAMETYPE_TEXT[ storedModeString ] : "#HUD_UNKNOWN"
	GetElem( menu, "GametypeAndMap" ).SetText( "#VAR_DASH_VAR", modeName, mapName )
	//GetElem( menu, "GametypeDesc" ).SetText( GAMETYPE_DESC[ storedModeString ] )

	//########################################
	// 				Team Logos
	//########################################

	local teamInfoPrefix = compactLayout ? "ScoreboardCompact" : "Scoreboard"
	local winningTeamLogo = GetElem( menu, teamInfoPrefix + "WinningTeamLogo" )
	local losingTeamLogo = GetElem( menu, teamInfoPrefix + "LosingTeamLogo" )
	local winningTeamScore = GetElem( menu, teamInfoPrefix + "WinningTeamScore" )
	local losingTeamScore = GetElem( menu, teamInfoPrefix + "LosingTeamScore" )
	if ( showList )
	{
		winningTeamLogo.Hide()
		losingTeamLogo.Hide()
		winningTeamScore.Hide()
		losingTeamScore.Hide()
	}
	else
	{
		winningTeamLogo.SetImage( logos[ winningTeam ] )
		winningTeamLogo.Show()
		losingTeamLogo.SetImage( logos[ losingTeam ] )
		losingTeamLogo.Show()
		winningTeamScore.SetText( scores[ winningTeam ].tostring() )
		winningTeamScore.Show()
		losingTeamScore.SetText( scores[ losingTeam ].tostring() )
		losingTeamScore.Show()
	}

	//########################################
	// 			Match loss protection
	//########################################

	if ( GetPersistentVar( "savedScoreboardData.hadMatchLossProtection" ) )
		GetElem( menu, "ScoreboardLossProtection" ).Show()
	else
		GetElem( menu, "ScoreboardLossProtection" ).Hide()

	//########################################
	// 		  Scoreboard categories
	//########################################

	local scoreboardValueNames = []
	if ( storedModeString == CAPTURE_POINT )
	{
		// added RIGHT to LEFT
		ShowScoreboardColumn( 6, "deaths" )
		ShowScoreboardColumn( 5, "pilotKills" )
		ShowScoreboardColumn( 4, "defense", true )
		ShowScoreboardColumn( 3, "hardpoint", true )
		ShowScoreboardColumn( 2, null )
		ShowScoreboardColumn( 1, null )
		ShowScoreboardColumn( 0, null )

		scoreboardValueNames.append( { var = "score_deaths", highlight = false } )
		scoreboardValueNames.append( { var = "score_kills", highlight = false } )
		scoreboardValueNames.append( { var = "score_defense", highlight = true } )
		scoreboardValueNames.append( { var = "score_assault", highlight = true } )
	}
	else if ( storedModeString == ATTRITION || storedModeString == FIRETEAM )
	{
		// added RIGHT to LEFT
		ShowScoreboardColumn( 6, "deaths" )
		ShowScoreboardColumn( 5, "npcKills" )
		ShowScoreboardColumn( 4, "titanKills" )
		ShowScoreboardColumn( 3, "pilotKills" )
		ShowScoreboardColumn( 2, "victory", true )
		ShowScoreboardColumn( 1, null )
		ShowScoreboardColumn( 0, null )

		scoreboardValueNames.append( { var = "score_deaths", highlight = false } )
		scoreboardValueNames.append( { var = "score_npcKills", highlight = false } )
		scoreboardValueNames.append( { var = "score_titanKills", highlight = false } )
		scoreboardValueNames.append( { var = "score_kills", highlight = false } )
		scoreboardValueNames.append( { var = "score_assault", highlight = true } )
	}
	else if ( storedModeString == CAPTURE_THE_FLAG || storedModeString == CAPTURE_THE_FLAG_PRO )
	{
		// added RIGHT to LEFT
		ShowScoreboardColumn( 6, "deaths" )
		ShowScoreboardColumn( 5, "titanKills" )
		ShowScoreboardColumn( 4, "pilotKills" )
		ShowScoreboardColumn( 3, "returns" )
		ShowScoreboardColumn( 2, "captures", true )
		ShowScoreboardColumn( 1, null )
		ShowScoreboardColumn( 0, null )

		scoreboardValueNames.append( { var = "score_deaths", highlight = false } )
		scoreboardValueNames.append( { var = "score_titanKills", highlight = false } )
		scoreboardValueNames.append( { var = "score_kills", highlight = false } )
		scoreboardValueNames.append( { var = "score_defense", highlight = false } )
		scoreboardValueNames.append( { var = "score_assault", highlight = true } )
	}
	else if ( storedModeString == MARKED_FOR_DEATH ||  storedModeString == MARKED_FOR_DEATH_PRO )
	{
			ShowScoreboardColumn( 6, "deaths" )
			ShowScoreboardColumn( 5, "titanKills" )
			ShowScoreboardColumn( 4, "pilotKills" )
			ShowScoreboardColumn( 3, "mfd_marksOutlasted" )
			ShowScoreboardColumn( 2, "mfd_markedKills", true )
			ShowScoreboardColumn( 1, null )
			ShowScoreboardColumn( 0, null )

			scoreboardValueNames.append( { var = "score_deaths", highlight = false } )
			scoreboardValueNames.append( { var = "score_titanKills", highlight = false } )
			scoreboardValueNames.append( { var = "score_kills", highlight = false } )
			scoreboardValueNames.append( { var = "score_defense", highlight = false } )
			scoreboardValueNames.append( { var = "score_assault", highlight = true } )
	}
	else if ( storedModeString == LAST_TITAN_STANDING || storedModeString == WINGMAN_LAST_TITAN_STANDING )
	{
		// added RIGHT to LEFT
		ShowScoreboardColumn( 6, "assists" )
		ShowScoreboardColumn( 5, "pilotKills" )
		ShowScoreboardColumn( 4, "deaths" )
		ShowScoreboardColumn( 3, "titanDamage" )
		ShowScoreboardColumn( 2, "titanKills", true )
		ShowScoreboardColumn( 1, null )
		ShowScoreboardColumn( 0, null )

		scoreboardValueNames.append( { var = "score_assists", highlight = false } )
		scoreboardValueNames.append( { var = "score_kills", highlight = false } )
		scoreboardValueNames.append( { var = "score_deaths", highlight = false } )
		scoreboardValueNames.append( { var = "score_defense", highlight = false } )
		scoreboardValueNames.append( { var = "score_titanKills", highlight = true } )
	}
	else if ( storedModeString == BIG_BROTHER )
	{
		// added RIGHT to LEFT
		ShowScoreboardColumn( 6, "deaths" )
		ShowScoreboardColumn( 5, "titanKills" )
		ShowScoreboardColumn( 4, "pilotKills", true )
		ShowScoreboardColumn( 3, "bombsDefused", true )
		ShowScoreboardColumn( 2, "bombsPlanted", true )
		ShowScoreboardColumn( 1, null )
		ShowScoreboardColumn( 0, null )

		scoreboardValueNames.append( { var = "score_deaths", highlight = false } )
		scoreboardValueNames.append( { var = "score_titanKills", highlight = false } )
		scoreboardValueNames.append( { var = "score_kills", highlight = true } )
		scoreboardValueNames.append( { var = "score_defense", highlight = true } )
		scoreboardValueNames.append( { var = "score_assault", highlight = true } )
	}
	else if ( storedModeString == SCAVENGER )
	{
		// added RIGHT to LEFT
		ShowScoreboardColumn( 6, "deaths" )
		ShowScoreboardColumn( 5, "titanKills" )
		ShowScoreboardColumn( 4, "pilotKills" )
		ShowScoreboardColumn( 3, "score_generic", true )
		ShowScoreboardColumn( 2, null )
		ShowScoreboardColumn( 1, null )
		ShowScoreboardColumn( 0, null )

		scoreboardValueNames.append( { var = "score_deaths", highlight = false } )
		scoreboardValueNames.append( { var = "score_titanKills", highlight = false } )
		scoreboardValueNames.append( { var = "score_kills", highlight = false } )
		scoreboardValueNames.append( { var = "score_assault", highlight = true } )
	}
	else if ( storedModeString == PILOT_SKIRMISH || storedModeString == LIVE_FIRE )
	{
		// added RIGHT to LEFT
		ShowScoreboardColumn( 6, "assists" )
		ShowScoreboardColumn( 5, "deaths" )
		ShowScoreboardColumn( 4, "pilotKills", true )
		ShowScoreboardColumn( 3, null )
		ShowScoreboardColumn( 2, null )
		ShowScoreboardColumn( 1, null )
		ShowScoreboardColumn( 0, null )

		scoreboardValueNames.append( { var = "score_assists", highlight = false } )
		scoreboardValueNames.append( { var = "score_deaths", highlight = false } )
		scoreboardValueNames.append( { var = "score_kills", highlight = true } )
	}
	else if ( storedModeString == GUN_GAME )
	{
		// added RIGHT to LEFT
		ShowScoreboardColumn( 6, "assists" )
		ShowScoreboardColumn( 5, "deaths" )
		ShowScoreboardColumn( 4, "pilotKills", true )
		ShowScoreboardColumn( 3, "score_generic", true )
		ShowScoreboardColumn( 2, null )
		ShowScoreboardColumn( 1, null )
		ShowScoreboardColumn( 0, null )

		scoreboardValueNames.append( { var = "score_assists", highlight = false } )
		scoreboardValueNames.append( { var = "score_deaths", highlight = false } )
		scoreboardValueNames.append( { var = "score_kills", highlight = true } )
		scoreboardValueNames.append( { var = "score_assault", highlight = true } )
	}
	else if ( storedModeString == TITAN_BRAWL || storedModeString == TITAN_BRAWL_AUTO || storedModeString == TURBO_TITAN_BRAWL
		|| storedModeString == TITAN_FFA || storedModeString == TURBO_TITAN_FFA )
	{
		// added RIGHT to LEFT
		ShowScoreboardColumn( 6, "assists" )
		ShowScoreboardColumn( 5, "deaths" )
		ShowScoreboardColumn( 4, "titanDamage" )
		ShowScoreboardColumn( 3, "titanKills", true )
		ShowScoreboardColumn( 2, null )
		ShowScoreboardColumn( 1, null )
		ShowScoreboardColumn( 0, null )

		scoreboardValueNames.append( { var = "score_assists", highlight = false } )
		scoreboardValueNames.append( { var = "score_deaths", highlight = false } )
		scoreboardValueNames.append( { var = "score_defense", highlight = false } )
		scoreboardValueNames.append( { var = "score_titanKills", highlight = true } )
	}
	else if ( storedModeString == TITAN_MFD || storedModeString == TITAN_MFD_PRO )
	{
		ShowScoreboardColumn( 6, "assists" )
		ShowScoreboardColumn( 5, "deaths" )
		ShowScoreboardColumn( 4, "titanKills" )
		ShowScoreboardColumn( 3, "mfd_marksOutlasted" )
		ShowScoreboardColumn( 2, "mfd_markedKills", true )
		ShowScoreboardColumn( 1, null )
		ShowScoreboardColumn( 0, null )

		scoreboardValueNames.append( { var = "score_assists", highlight = false } )
		scoreboardValueNames.append( { var = "score_deaths", highlight = false } )
		scoreboardValueNames.append( { var = "score_titanKills", highlight = false } )
		scoreboardValueNames.append( { var = "score_defense", highlight = false } )
		scoreboardValueNames.append( { var = "score_assault", highlight = true } )
	}
	else
	{
		// added RIGHT to LEFT
		ShowScoreboardColumn( 6, "assists" )
		ShowScoreboardColumn( 5, "titanKills" )
		ShowScoreboardColumn( 4, "deaths", true )
		ShowScoreboardColumn( 3, "pilotKills", true )
		ShowScoreboardColumn( 2, null )
		ShowScoreboardColumn( 1, null )
		ShowScoreboardColumn( 0, null )

		scoreboardValueNames.append( { var = "score_assists", highlight = false } )
		scoreboardValueNames.append( { var = "score_titanKills", highlight = false } )
		scoreboardValueNames.append( { var = "score_deaths", highlight = true } )
		scoreboardValueNames.append( { var = "score_kills", highlight = true } )
	}

	//########################################
	// 		  List each player info
	//########################################

	if ( showList )
	{
		ShowPlayerList( savedTeams, numPlayers[ TEAM_IMC ] + numPlayers[ TEAM_MILITIA ], maxTeamPlayers * 2, scoreboardValueNames )
		return
	}

	HidePlayerList()

	// The second team's rows are below all 9 rows of the first. Teams of 8 leave the 9th empty: move them up into it, or
	// their last row is over the bottom of the frame.
	local teamRows = max( maxTeamPlayers, max( numPlayers[ winningTeam ], numPlayers[ losingTeam ] ) )
	SetLosingRowsOffset( teamRows == STOCK_LAYOUT_MAX_TEAM ? -10 : 2 )

	local playerDataVars = {}
	playerDataVars[ TEAM_IMC ] <- "playersIMC"
	playerDataVars[ TEAM_MILITIA ] <- "playersMCOR"

	// savedScoreboardData.playersIMC/playersMCOR hold this many players per team (persistent data definition);
	// rows past it have no saved data and stay empty slots.
	local savedPlayersPerTeam = PersistenceGetArrayCount( "savedScoreboardData.playersIMC" )
	local rowsPerTeam = compactLayout ? MAX_PLAYERS_PER_TEAM : STOCK_PLAYERS_PER_TEAM
	local rowPanelName = compactLayout ? "PlayerCompact" : "Player"

	// Winning team
	local playerIndex = GetPersistentVar( "savedScoreboardData.playerIndex" )
	local friendlyColor = friendlyTeam == winningTeam
	local playerDataVar = playerDataVars[ winningTeam ]
	for ( local i = 0 ; i < rowsPerTeam ; i++ )
	{
		local panelName = "Winning" + rowPanelName + i
		local buttonName = compactLayout ? null : "BtnWinningPlayer" + i
		if ( i >= maxTeamPlayers && i >= numPlayers[ winningTeam ] )
			UpdatePlayerBar( panelName, buttonName, friendlyColor, false, i, null, null, false )	// Completely hide player slot
		else if ( i < numPlayers[ winningTeam ] && i < savedPlayersPerTeam )
			UpdatePlayerBar( panelName, buttonName, friendlyColor, friendlyColor && playerIndex == i, i, playerDataVar, scoreboardValueNames )	// Show player info in slot
		else
			UpdatePlayerBar( panelName, buttonName, friendlyColor, false, i )	// empty player slot
	}

	// Losing team
	friendlyColor = friendlyTeam == losingTeam
	playerDataVar = playerDataVars[ losingTeam ]
	for ( local i = 0 ; i < rowsPerTeam ; i++ )
	{
		local panelName = "Losing" + rowPanelName + i
		local buttonName = compactLayout ? null : "BtnLosingPlayer" + i
		if ( i >= maxTeamPlayers && i >= numPlayers[ losingTeam ] )
			UpdatePlayerBar( panelName, buttonName, friendlyColor, false, i, null, null, false )	// Completely hide player slot
		else if ( i < numPlayers[ losingTeam ] && i < savedPlayersPerTeam )
			UpdatePlayerBar( panelName, buttonName, friendlyColor, friendlyColor && playerIndex == i, i, playerDataVar, scoreboardValueNames )	// Show player info in slot
		else
			UpdatePlayerBar( panelName, buttonName, friendlyColor, false, i )	// empty player slot
	}
}

// The board of a match without two teams: every player in one list, or the teams of Fireteam and Wingman FFA one below the
// other, each under a heading. savedTeams is empty for the former.
function ShowPlayerList( savedTeams, numListed, maxPlayers, valueNames )
{
	listEntries = GetPlayerListEntries( savedTeams, numListed, maxPlayers, true )
	if ( listEntries.len() > PLAYER_LIST_ROWS )
		listEntries = GetPlayerListEntries( savedTeams, numListed, maxPlayers, false )
	listValueNames = valueNames
	listScroll = 0

	// one block of rows, and none in the panels below the list
	SetLosingRowsOffset( 0 )
	for ( local i = PLAYER_LIST_ROWS; i < STOCK_PLAYERS_PER_TEAM * 2; i++ )
	{
		local rowName = GetPlayerListRowName( i )
		UpdatePlayerBar( rowName, "Btn" + rowName, false, false, 0, null, null, false )
	}

	UpdatePlayerList()
}

function HidePlayerList()
{
	listEntries = []
	listScroll = 0

	for ( local i = 0; i < PLAYER_LIST_ROWS; i++ )
		GetElem( menu, "PlayerListHeading" + i ).Hide()
	GetElem( menu, "PlayerListScrollTrack" ).Hide()
	GetElem( menu, "PlayerListScrollThumb" ).Hide()
}

// Distance of the stock panels' second block of rows from the first, in 480ths of the screen height
function SetLosingRowsOffset( offset )
{
	GetElem( menu, "LosingPlayer0" ).SetPos( 0, (offset * menu.GetSize()[1] / 480.0).tointeger() )
}

function GetPlayerListRowName( row )
{
	return row < STOCK_PLAYERS_PER_TEAM ? "WinningPlayer" + row : "LosingPlayer" + ( row - STOCK_PLAYERS_PER_TEAM )
}

// The rows of the list, each { savedTeam, player, friendly }: a team's heading (savedTeam), a player by his index in the saved
// order, or an empty slot (neither). withEmpty adds the empty slots, and the teams without a player.
function GetPlayerListEntries( savedTeams, numListed, maxPlayers, withEmpty )
{
	local playerIndex = GetPersistentVar( "savedScoreboardData.playerIndex" )
	local entries = []

	if ( savedTeams.len() == 0 )
	{
		for ( local i = 0; i < numListed; i++ )
			entries.append( { savedTeam = null, player = i, friendly = i == playerIndex } )
		while ( withEmpty && entries.len() < min( maxPlayers, PLAYER_LIST_ROWS ) )
			entries.append( { savedTeam = null, player = null, friendly = false } )
		return entries
	}

	local teamSize = GetMultiTeamSize( EOGGetSavedGameMode() )
	foreach ( savedTeam in savedTeams )
	{
		if ( savedTeam.numPlayers == 0 && !withEmpty )
			continue

		local friendly = playerIndex >= savedTeam.firstPlayer && playerIndex < savedTeam.firstPlayer + savedTeam.numPlayers
		entries.append( { savedTeam = savedTeam, player = null, friendly = friendly } )
		for ( local i = 0; i < savedTeam.numPlayers; i++ )
			entries.append( { savedTeam = null, player = savedTeam.firstPlayer + i, friendly = friendly } )
		for ( local i = savedTeam.numPlayers; withEmpty && i < teamSize; i++ )
			entries.append( { savedTeam = null, player = null, friendly = friendly } )
	}

	return entries
}

// Fills the panels with the part of the list that is scrolled to
function UpdatePlayerList()
{
	local playerIndex = GetPersistentVar( "savedScoreboardData.playerIndex" )
	local numPlayersIMC = GetPersistentVar( "savedScoreboardData.numPlayersIMC" )
	local gameMode = EOGGetSavedGameMode()

	for ( local i = 0; i < PLAYER_LIST_ROWS; i++ )
	{
		local rowName = GetPlayerListRowName( i )
		local entry = listScroll + i < listEntries.len() ? listEntries[ listScroll + i ] : null

		local heading = GetElem( menu, "PlayerListHeading" + i )
		if ( entry == null || entry.savedTeam != null )
			UpdatePlayerBar( rowName, "Btn" + rowName, false, false, 0, null, null, false )
		else if ( entry.player == null )
			UpdatePlayerBar( rowName, "Btn" + rowName, entry.friendly, false, 0 )
		else if ( entry.player < numPlayersIMC )
			UpdatePlayerBar( rowName, "Btn" + rowName, entry.friendly, entry.player == playerIndex, entry.player, "playersIMC", listValueNames )
		else
			UpdatePlayerBar( rowName, "Btn" + rowName, entry.friendly, entry.player == playerIndex, entry.player - numPlayersIMC, "playersMCOR", listValueNames )

		if ( entry == null || entry.savedTeam == null )
		{
			heading.Hide()
			continue
		}

		heading.GetChild( "Logo" ).SetImage( GetMultiTeamLogo( entry.savedTeam.team, gameMode ) )
		heading.GetChild( "TeamName" ).SetText( GetMultiTeamNameToken( entry.savedTeam.team, gameMode ) )
		heading.GetChild( "Score" ).SetText( entry.savedTeam.score.tostring() )
		heading.Show()
	}

	local track = GetElem( menu, "PlayerListScrollTrack" )
	local thumb = GetElem( menu, "PlayerListScrollThumb" )
	if ( listEntries.len() <= PLAYER_LIST_ROWS )
	{
		track.Hide()
		thumb.Hide()
		return
	}

	local trackHeight = track.GetHeight()
	thumb.SetHeight( trackHeight * PLAYER_LIST_ROWS / listEntries.len() )
	thumb.SetY( track.GetPos()[1] + trackHeight * listScroll / listEntries.len() )
	track.Show()
	thumb.Show()
}

function ScrollPlayerList( rows )
{
	local scroll = max( 0, min( listScroll + rows, listEntries.len() - PLAYER_LIST_ROWS ) )
	if ( scroll == listScroll )
		return

	listScroll = scroll
	UpdatePlayerList()
}

function PlayerList_WheelUp(...)
{
	ScrollPlayerList( -PLAYER_LIST_WHEEL_ROWS )
}

function PlayerList_WheelDown(...)
{
	ScrollPlayerList( PLAYER_LIST_WHEEL_ROWS )
}

function PlayerList_Up(...)
{
	ScrollPlayerList( -1 )
}

function PlayerList_Down(...)
{
	ScrollPlayerList( 1 )
}

function RegisterPlayerListInput()
{
	if ( listInputRegistered || listEntries.len() <= PLAYER_LIST_ROWS )
		return

	RegisterButtonPressedCallback( MOUSE_WHEEL_UP, PlayerList_WheelUp )
	RegisterButtonPressedCallback( MOUSE_WHEEL_DOWN, PlayerList_WheelDown )
	RegisterButtonPressedCallback( KEY_UP, PlayerList_Up )
	RegisterButtonPressedCallback( KEY_DOWN, PlayerList_Down )
	RegisterButtonPressedCallback( BUTTON_DPAD_UP, PlayerList_Up )
	RegisterButtonPressedCallback( BUTTON_DPAD_DOWN, PlayerList_Down )
	listInputRegistered = true
}

function DeregisterPlayerListInput()
{
	if ( !listInputRegistered )
		return

	DeregisterButtonPressedCallback( MOUSE_WHEEL_UP, PlayerList_WheelUp )
	DeregisterButtonPressedCallback( MOUSE_WHEEL_DOWN, PlayerList_WheelDown )
	DeregisterButtonPressedCallback( KEY_UP, PlayerList_Up )
	DeregisterButtonPressedCallback( KEY_DOWN, PlayerList_Down )
	DeregisterButtonPressedCallback( BUTTON_DPAD_UP, PlayerList_Up )
	DeregisterButtonPressedCallback( BUTTON_DPAD_DOWN, PlayerList_Down )
	listInputRegistered = false
}

function SetEOGScoreboardLayout( compact )
{
	compactLayoutShown = compact

	foreach ( side in [ "Winning", "Losing" ] )
	{
		for ( local i = 0 ; i < STOCK_PLAYERS_PER_TEAM ; i++ )
		{
			local panel = GetElem( menu, side + "Player" + i )
			local button = GetElementsByClassname( menu, "Btn" + side + "Player" + i )[0]
			if ( compact )
			{
				panel.Hide()
				button.Hide()
			}
			else
			{
				panel.Show()
				button.Show()
			}
		}

		// The compact rows are shown, in two steps, by EOGScoreboard_ShowCompactRows
		if ( !compact )
		{
			for ( local i = 0 ; i < MAX_PLAYERS_PER_TEAM ; i++ )
				GetElem( menu, side + "PlayerCompact" + i ).Hide()
		}

		if ( compact )
		{
			GetElem( menu, "Scoreboard" + side + "TeamLogo" ).Hide()
			GetElem( menu, "Scoreboard" + side + "TeamScore" ).Hide()
		}
		else
		{
			GetElem( menu, "ScoreboardCompact" + side + "TeamLogo" ).Hide()
			GetElem( menu, "ScoreboardCompact" + side + "TeamScore" ).Hide()
			for ( local i = 0 ; i <= 6 ; i++ )
				GetElem( menu, "ScoreboardCompact" + side + "ColumnIcon" + i ).Hide()
		}
	}

	// The compact rows start where the stock title is; move the title up into the free band under the page buttons.
	local title = GetElem( menu, "GametypeAndMap" )
	if ( eogTitleStockY == null )
		eogTitleStockY = title.GetPos()[1]
	if ( compact )
		title.SetY( (EOG_COMPACT_TITLE_Y * menu.GetSize()[1] / 480.0).tointeger() )
	else
		title.SetY( eogTitleStockY )
}

function UpdatePlayerBar( panelName, buttonName, friendlyColor, isLocalPlayer, index, teamVar = null, valueNames = null, visible = true )
{
	local panel = GetElem( menu, panelName )
	Assert( panel != null )

	// Background
	local background = panel.GetChild( "Background" )
	if ( teamVar == null )
	{
		if ( friendlyColor )
			background.SetImage( SCOREBOARD_MATERIAL_FRIENDLY_SLOT )
		else
			background.SetImage( SCOREBOARD_MATERIAL_ENEMY_SLOT )
	}
	else
	{
		if ( friendlyColor )
			background.SetImage( SCOREBOARD_MATERIAL_FRIENDLY_PLAYER_EVEN )
		else
			background.SetImage( SCOREBOARD_MATERIAL_ENEMY_PLAYER_EVEN )
	}
	if ( visible )
		background.Show()
	else
		background.Hide()

	// Player name
	local nameLabel = panel.GetChild( "PlayerName" )
	if ( teamVar == null )
		nameLabel.Hide()
	else
	{
		local playerName = GetPersistentVar( "savedScoreboardData." + teamVar + "[" + index + "].name" )
		nameLabel.SetText( playerName )
		nameLabel.Show()

		if ( isLocalPlayer )
			nameLabel.SetColor( LOCALPLAYER_NAME_COLOR[0], LOCALPLAYER_NAME_COLOR[1], LOCALPLAYER_NAME_COLOR[2] )
		else
			nameLabel.SetColor( 230, 230, 230 )
	}
	// Player UID button (the compact rows have none)
	if ( buttonName != null )
	{
		local button = GetElementsByClassname( menu, buttonName )[0]
		Assert( button != null )

		if ( "playerUID" in button.s )
			delete button.s.playerUID

		if ( teamVar == null )
			button.SetEnabled( false )
		else
		{
			button.SetEnabled( true )
			button.s.playerUID <- GetPersistentVar( "savedScoreboardData." + teamVar + "[" + index + "].xuid" )
		}
	}

	// Player level
	local levelLabel = panel.GetChild( "PlayerLevel" )
	if ( teamVar == null )
	{
		levelLabel.SetText( "" )
		levelLabel.Hide()
	}
	else
	{
		local playerLevel = GetPersistentVar( "savedScoreboardData." + teamVar + "[" + index + "].level" )
		levelLabel.SetText( playerLevel.tostring() )
		levelLabel.Show()
	}

	// Player gen or rank icon
	local genLabel = panel.GetChild( "GenIcon" )
	if ( teamVar == null )
	{
		genLabel.SetImage( "" )
		genLabel.Hide()
	}
	else
	{
		local imageName

		if ( GetPersistentVar( "savedScoreboardData." + teamVar + "[" + index + "].playingRanked" ) )
		{
			local playerRank = GetPersistentVar( "savedScoreboardData." + teamVar + "[" + index + "].rank" )
			imageName =  GetRankImage( playerRank )
		}
		else
		{
			local playerGen = GetPersistentVar( "savedScoreboardData." + teamVar + "[" + index + "].gen" )
			imageName = "../ui/menu/generation_icons/generation_" + playerGen
		}

		genLabel.SetImage( imageName )
		genLabel.Show()
	}

	// Score values
	for( local i = 6 ; i >= 0 ; i-- )
	{
		local value = panel.GetChild( "ColumnValue" + i )
		local line = panel.GetChild( "ColumnValueLine" + i )

		if ( valueNames == null || i < 7 - valueNames.len() )
		{
			value.Hide()
			line.Hide()
		}
		else
		{
			local var = valueNames[ 6 - i ].var
			local highlight = valueNames[ 6 - i ].highlight
			local val = GetPersistentVar( "savedScoreboardData." + teamVar + "[" + index + "]." + var )
			value.SetText( val.tostring() )
			value.Show()
			line.Show()

			if ( highlight )
			{
				value.SetColor( data_highlight_color )
				if ( friendlyColor )
					value.SetColorBG( data_highlight_bg_color_friendly )
				else
					value.SetColorBG( data_highlight_bg_color_enemy )
			}
			else
			{
				value.SetColor( data_default_color )
				value.SetColorBG( data_no_highlight_bg_color )

			}
		}
	}
}

function ShowScoreboardColumn( index, varType, highlight = false )
{
	local descLabel = GetElem( menu, "ScoreboardColumnLabels" + index )
	local iconBackground = GetElem( menu, "ScoreboardColumnIconBackground" + index )
	local icon = GetElem( menu, "ScoreboardColumnIcon" + index )
	local image = null

	switch( varType )
	{
		case "assists":
			descLabel.SetText( "#SCOREBOARD_ASSISTS" )
			image = SCOREBOARD_MATERIAL_ASSISTS
			break

		case "titanKills":
			descLabel.SetText( "#SCOREBOARD_TITAN_KILLS" )
			image = SCOREBOARD_MATERIAL_TITAN_KILLS
			break

		case "deaths":
			descLabel.SetText( "#SCOREBOARD_DEATHS" )
			image = SCOREBOARD_MATERIAL_DEATHS
			break

		case "pilotKills":
			descLabel.SetText( "#SCOREBOARD_PILOT_KILLS" )
			image = SCOREBOARD_MATERIAL_PILOT_KILLS
			break

		case "returns":
			descLabel.SetText( "#SCOREBOARD_RETURNS" )
			image = SCOREBOARD_MATERIAL_FLAG_RETURN
			break

		case "hardpoint":
			descLabel.SetText( "#SCOREBOARD_ASSAULT" )
			image = SCOREBOARD_MATERIAL_HARDPOINT
			break

		case "assault":
			descLabel.SetText( "#SCOREBOARD_ASSAULT" )
			image = SCOREBOARD_MATERIAL_ASSAULT
			break

		case "captures":
			descLabel.SetText( "#SCOREBOARD_CAPTURES" )
			image = SCOREBOARD_MATERIAL_FLAG_CAPTURE
			break

		case "npcKills":
			descLabel.SetText( "#SCOREBOARD_GRUNT_KILLS" )
			image = SCOREBOARD_MATERIAL_NPC_KILLS
			break

		case "victory":
			descLabel.SetText( "#SCOREBOARD_AT_POINTS" )
			image = SCOREBOARD_MATERIAL_VICTORY_CONTRIBUTION
			break

		case "defense":
			descLabel.SetText( "#SCOREBOARD_DEFENSE" )
			image = SCOREBOARD_MATERIAL_DEFENSE
			break

		case "mfd_markedKills":
			descLabel.SetText( "#SCOREBOARD_MFD_SCORE" )
			image = SCOREBOARD_MATERIAL_MARKED_FOR_DEATH_TARGET_KILLS
			break

		case "mfd_marksOutlasted":
			descLabel.SetText( "#SCOREBOARD_MFD_MARKS_OUTLASTED" )
			image = SCOREBOARD_MATERIAL_DEFENSE
			break

		case "score_generic":
			descLabel.SetText( "#SCOREBOARD_SCORE" )
			image = SCOREBOARD_MATERIAL_FLAG_CAPTURE
			break

		case "bombsPlanted":
			descLabel.SetText( "#SCOREBOARD_BOMBS_PLANTED" )
			image = SCOREBOARD_MATERIAL_BOMB_PLANTED
			break

		case "bombsDefused":
			descLabel.SetText( "#SCOREBOARD_BOMBS_DEFUSED" )
			image = SCOREBOARD_MATERIAL_BOMB_DEFUSED
			break

		case "titanDamage":
			descLabel.SetText( "#SCOREBOARD_TITAN_DAMAGE" )
			image = SCOREBOARD_MATERIAL_TITAN_DAMAGE
			break

		default:
			Assert( varType == null )
			break
	}

	if ( image != null )
		icon.SetImage( image )

	if ( varType == null )
	{
		descLabel.Hide()
		iconBackground.Hide()
		icon.Hide()
	}
	else
	{
		if ( highlight )
		{
			descLabel.SetColor( header_highlight_color )
			icon.SetAlpha( 255 )
		}
		else
		{
			descLabel.SetColor( header_default_color )
			icon.SetAlpha( 127 )
		}

		descLabel.Show()
		iconBackground.Show()
		icon.Show()
	}

	if ( !compactLayout )
		return

	// The stock column header lines up with the stock panels only; the compact rows get an icon per team block.
	descLabel.Hide()
	iconBackground.Hide()
	icon.Hide()

	foreach ( side in [ "Winning", "Losing" ] )
	{
		local compactIcon = GetElem( menu, "ScoreboardCompact" + side + "ColumnIcon" + index )
		if ( varType == null )
		{
			compactIcon.Hide()
			continue
		}

		compactIcon.SetImage( image )
		compactIcon.SetAlpha( highlight ? 255 : 127 )
		compactIcon.Show()
	}
}

function ScoreboardPlayerButton_GetFocus( button )
{
	uiGlobal.eogScoreboardFocusedButton = button
	UpdateFooterButtons()
}

function ScoreboardPlayerButton_LoseFocus( button )
{
	uiGlobal.eogScoreboardFocusedButton = null
	UpdateFooterButtons()
}

function ScoreboardPlayerButton_Click( button )
{
	Assert( "playerUID" in button.s )
	if ( button.s.playerUID != "" )
		ShowPlayerProfileCardForUID( button.s.playerUID )
}

function EOGScoreboard_FooterData( footerData )
{
	footerData.gamepad.append( { label = "#B_BUTTON_BACK" } )
	footerData.pc.append( { label = "#BACK", func = PCBackButton_Activate } )

/*
	if ( uiGlobal.eogScoreboardFocusedButton != null && ("playerUID" in uiGlobal.eogScoreboardFocusedButton.s) )
	{
		footerData.pc.append( { label = "#MOUSE1_VIEW_PLAYER_PROFILE" } )
		if ( Durango_IsDurango() )
			footerData.gamepad.append( { label = "#A_BUTTON_GAMERCARD" } )
		else
			footerData.gamepad.append( { label = "#A_BUTTON_PLAYER_PROFILE" } )
	}
*/
}