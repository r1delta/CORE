const MAX_SCORE_COLUMNS = 7
const SCOREBOARD_PLAYER_HEIGHT = 20
const SCOREBOARD_PLAYER_HEIGHT_9V9 = 18
const SCOREBOARD_MAX_ROWS = 9 // rows 0 - 8 per team exist in resource/ui/hudscoreboard.res
const SCOREBOARD_PLAYER_SEPARATOR_HEIGHT = 1
// The multi team modes (Survival, Fireteam, Wingman FFA) come with the CORE-partner 'survival' content; this file
// also runs on content without them, so it names their game types itself and asks for IsMultiTeamMode only where
// that content defines it.
const SCOREBOARD_GAMETYPE_SURVIVAL = "survival"
const SCOREBOARD_GAMETYPE_FIRETEAM = "fireteam"
// R1Delta: up to SCOREBOARD_STOCK_MAX_TEAM_ROWS rows per team the stock layout is used unchanged. Above that the
// ScoreboardCompact* groups of hudscoreboard.res (SCOREBOARD_COMPACT_MAX_TEAM_ROWS per team, 10-unit rows with
// ScoreboardColumnHeaderFont) are used and the two teams are placed side by side.
const SCOREBOARD_STOCK_MAX_TEAM_ROWS = 9
const SCOREBOARD_COMPACT_MAX_TEAM_ROWS = 32
const SCOREBOARD_PLAYER_HEIGHT_COMPACT = 10
const SCOREBOARD_COMPACT_ROW_WIDTH = 300
const SCOREBOARD_COMPACT_COLUMN_WIDTH = 24
const SCOREBOARD_COMPACT_TEAM_GAP = 10
const SCOREBOARD_COMPACT_NAME_X = 58			// Name xpos inside a compact row (hudscoreboard.res)
const SCOREBOARD_COMPACT_CONNECTION_WIDTH = 22	// Connection wide; Column6 sits 1 unit left of it
const SCOREBOARD_COMPACT_STATUS_X = 12			// Status and Art offsets inside a compact row; both are placed
const SCOREBOARD_COMPACT_ART_X = 23				// by PlaceCompactRowIcons, not pinned in hudscoreboard.res

// Frontier Defense with more than SCOREBOARD_STOCK_MAX_TEAM_ROWS players: one column of compact rows with the player numbers in a
// column left of them, and right of the rows the wave block (the "_C" set of hudscoreboard.res): wave number and name, remaining
// enemies, and the enemy cards in a grid of as many columns as fit (SCOREBOARD_COOP_CARD_COLUMNS_WANTED if the rows can narrow to
// SCOREBOARD_COOP_MIN_ROW_WIDTH for them). The blocks are drawn as on the 4 row board's background texture. Units are 480ths of the
// screen height.
const SCOREBOARD_COOP_NUMBER_COLUMN = 11			// player number (10) and a gap, left of the rows
const SCOREBOARD_COOP_PANEL_GAP = 2				// players panel to wave panel (ScoreboardCoopWavePanel_C xpos)
const SCOREBOARD_COOP_PANEL_TOP = 12				// panels' top above the first row (ScoreboardCoopPlayersPanel_C ypos)
const SCOREBOARD_COOP_PANEL_INSET = 4			// panels to the background's right and bottom edges
const SCOREBOARD_COOP_WAVE_PAD = 6				// inside the wave panel, left and right of the cards
const SCOREBOARD_COOP_BOTTOM_PAD = 4				// lowest content to the panels' bottom
const SCOREBOARD_COOP_CARD_GAP = 6				// between cards, as the stock block
const SCOREBOARD_COOP_CARD_ROW_GAP = 5
const SCOREBOARD_COOP_CARD_COLUMNS_WANTED = 3
const SCOREBOARD_COOP_MAX_CARD_COLUMNS = 5
const SCOREBOARD_COOP_MIN_ROW_WIDTH = 250
const SCOREBOARD_COOP_FRAME_ALPHA = 132			// the frame's alpha in the co-op background texture

// Multi team modes (Fireteam, Wingman FFA): the board lists the teams as groups of player rows, each under a heading. Heights
// in 480ths of the screen height. A board uses the first set if all its groups fit under the header with it, else the compact
// one.
const SCOREBOARD_GROUP_ROW_HEIGHT = 20
const SCOREBOARD_GROUP_HEADING_HEIGHT = 12
const SCOREBOARD_GROUP_GAP = 8
const SCOREBOARD_GROUP_ROW_HEIGHT_COMPACT = 15
const SCOREBOARD_GROUP_HEADING_HEIGHT_COMPACT = 10
const SCOREBOARD_GROUP_GAP_COMPACT = 3
// Room for the groups. The board is centered and has the footer line (18) under it: 480 less the header (78), the bottom
// margin, twice the footer line and twice 2 to the edges of the screen.
const SCOREBOARD_GROUPS_MAX_HEIGHT = 360
const SCOREBOARD_GROUPS_BOTTOM_MARGIN = 2
const SCOREBOARD_GROUPS_SCREEN_MARGIN = 4 // least room left and right of the board
const SCOREBOARD_GROUP_HEADINGS = 8 // ScoreboardGroupHeading0 - 7 exist in resource/ui/hudscoreboard.res
const SCOREBOARD_MATERIAL_GEN1 = "../ui/menu/generation_icons/generation_0"
const SCOREBOARD_MATERIAL_GEN2 = "../ui/menu/generation_icons/generation_1"
const SCOREBOARD_MATERIAL_GEN3 = "../ui/menu/generation_icons/generation_2"
const SCOREBOARD_MATERIAL_GEN4 = "../ui/menu/generation_icons/generation_3"
const SCOREBOARD_MATERIAL_GEN5 = "../ui/menu/generation_icons/generation_4"
const SCOREBOARD_MATERIAL_GEN6 = "../ui/menu/generation_icons/generation_5"
const SCOREBOARD_MATERIAL_GEN7 = "../ui/menu/generation_icons/generation_6"
const SCOREBOARD_MATERIAL_GEN8 = "../ui/menu/generation_icons/generation_7"
const SCOREBOARD_MATERIAL_GEN9 = "../ui/menu/generation_icons/generation_8"
const SCOREBOARD_MATERIAL_GEN10 = "../ui/menu/generation_icons/generation_9"

const SCOREBOARD_BACKGROUND = "../ui/menu/scoreboard/scoreboard"

function main()
{
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_FRIENDLY_PLAYER_EVEN )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_FRIENDLY_PLAYER_ODD )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_FRIENDLY_SLOT )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_ENEMY_PLAYER_EVEN )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_ENEMY_PLAYER_ODD )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_ENEMY_SLOT )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_MIC_INACTIVE )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_MIC_ACTIVE )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_MIC_MUTED )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_MIC_PARTYCHAT )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_STATUS_DEAD )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_STATUS_TITAN )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_STATUS_PILOT )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_STATUS_ALIVE_WITH_PET )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_STATUS_DEAD_WITH_PET )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_STATUS_EVAC )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_STATUS_TITAN_BURN )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_STATUS_TITAN_BURN_ENEMY )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_STATUS_PILOT_BURN )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_STATUS_PILOT_BURN_ENEMY )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_STATUS_ALIVE_WITH_PET_PILOT_BURN )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_STATUS_ALIVE_WITH_PET_PILOT_BURN_ENEMY )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_STATUS_ALIVE_WITH_PET_TITAN_BURN )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_STATUS_ALIVE_WITH_PET_TITAN_BURN_ENEMY )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_STATUS_DEAD_WITH_PET_BURN )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_STATUS_DEAD_WITH_PET_BURN_ENEMY )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_CONNECTION_QUALITY_1 )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_CONNECTION_QUALITY_2 )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_CONNECTION_QUALITY_3 )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_CONNECTION_QUALITY_4 )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_CONNECTION_QUALITY_5 )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_GEN1 )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_GEN2 )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_GEN3 )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_GEN4 )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_GEN5 )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_GEN6 )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_GEN7 )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_GEN8 )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_GEN9 )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_GEN10 )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_PROMO )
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

	//CoOp Precaches
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_COOP_TITAN )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_COOP_EMP_TITAN )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_COOP_MORTAR_TITAN )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_COOP_NUKE_TITAN )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_COOP_SUICIDE_SPECTRE )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_COOP_SNIPER_SPECTRE )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_COOP_SPECTRE )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_COOP_GRUNT )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_COOP_CLOAK_DRONE )

	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_COOP_BACKGROUND )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_COOP_INFO_BOX )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_COOP_STARS )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_COOP_STARS_EMPTY )

	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_COOP_PLAYER_NUMBER_1 )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_COOP_PLAYER_NUMBER_2 )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_COOP_PLAYER_NUMBER_3 )
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_COOP_PLAYER_NUMBER_4 )

	//Gamemode specific material. Long term need better way to do this.
	PrecacheHUDMaterial( SCOREBOARD_MATERIAL_MARKED_FOR_DEATH_TARGET_KILLS )

	// Precache the ranked icons
	for ( local i = 1; i <= RANKED_TIER_COUNT; i++ )
	{
		for ( local j = 1; j <= RANKED_DIVISION_COUNT; j++ )
		{
			PrecacheHUDMaterial( "../ui/menu/rank_icons/tier_" + i + "_" + j )
		}
	}

	PrecacheHUDMaterial( "HUD/coop/coop_char_dead" )

	Globalize( InitScoreboard )
	Globalize( ShowScoreboard )
	Globalize( HideScoreboard )
	Globalize( IsInScoreboard )
	Globalize( ClientCodeCallback_ScoreboardSelectionInput )
	Globalize( ClientCodeCallback_ToggleScoreboard )
	Globalize( AddColumnLabel )

	RegisterServerVarChangeCallback( "gameState", GameStateChanged )

	if ( !IsTrainingLevel() )
	{
		RegisterConCommandTriggeredCallback( "+showscores", ScoreboardButtonPressed )
		RegisterMenuButtonPressedCallback( BUTTON_BACK, ScoreboardButtonPressed )
	}

	if ( GAMETYPE == COOPERATIVE )
	{
		// only supporting ten waves at this point.
		level.waveNumberToString <- []
		level.waveNumberToString.append( "#TD_WAVE_ONE" )
		level.waveNumberToString.append( "#TD_WAVE_TWO" )
		level.waveNumberToString.append( "#TD_WAVE_THREE" )
		level.waveNumberToString.append( "#TD_WAVE_FOUR" )
		level.waveNumberToString.append( "#TD_WAVE_FIVE" )
		level.waveNumberToString.append( "#TD_WAVE_SIX" )
		level.waveNumberToString.append( "#TD_WAVE_SEVEN" )
		level.waveNumberToString.append( "#TD_WAVE_EIGHT" )
		level.waveNumberToString.append( "#TD_WAVE_NINE" )
		level.waveNumberToString.append( "#TD_WAVE_TEN" )
		level.waveNumberToString.append( "A Wave Too Many:" )
	}

	RegisterSignal( "OnHideScoreboard" )

	file.showingScoreboard <- false
	file.selectedPlayer <- null
	file.prevPlayer <- null
	file.nextPlayer <- null
	file.developer <- GetDeveloperLevel()

	file.evacPlayers <- {}

	file.autoTitanRoster <- {}
	file.autoTitanRoster[TEAM_IMC] <- []
	file.autoTitanRoster[TEAM_MILITIA] <- []
	file.autoTitanRosterEncoded <- {}
	file.autoTitanRosterEncoded[TEAM_IMC] <- ""
	file.autoTitanRosterEncoded[TEAM_MILITIA] <- ""

	file.menuColorCorrection <- ColorCorrection_Register( "materials/correction/menu_background.raw" )

	AddKillReplayStartedCallback( HideCrosshairIfScoreBoardIsShowing )
}

function ClientCodeCallback_ToggleScoreboard()
{
	if ( IsTrainingLevel() )
		return

	ScoreboardButtonPressed( null )
}

function IsInScoreboard( player )
{
	return file.showingScoreboard
}

function ScoreboardButtonPressed( localPlayer )
{
	if ( GetGameState() == eGameState.Postmatch )
		return

	//HACK - Need to update COOP to use GameStateEpilogue/Postmatch in a proper fashion.
	if ( GAMETYPE == COOPERATIVE && Coop_IsGameOver() )
		return

	if ( GAMETYPE == SCOREBOARD_GAMETYPE_SURVIVAL )
	{
		// Survival has no scoreboard: the scoreboard key asks the server for the skill menu, which explains a Spectre's
		// abilities instead of skills
		GetLocalClientPlayer().ClientCommand( "SurvivalSkillMenu" )
		return
	}

	if ( file.showingScoreboard )
		HideScoreboard()
	else
		thread ShowScoreboard()
}

function AddColumnLabel( scoreboard, varName, icon, headerString, minWidth, highlight, updateFunc, columnLocalize = "#SCOREBOARD_N" )
{
	Assert( !( varName in file.columnLabels ) )

	file.numScoreColums++
	local resIndex = MAX_SCORE_COLUMNS - file.numScoreColums

	file.columnIconBackgrounds[ varName ] <- HudElement( "ScoreboardColumnIconBackground" + resIndex, scoreboard )

	file.columnIcons[ varName ] <- HudElement( "ScoreboardColumnIcon" + resIndex, scoreboard )
	file.columnIcons[ varName ].SetImage( icon )

	if ( file.compact )
	{
		foreach ( teamName, team in file.compactTeams )
		{
			local compactIcon = HudElement( "ScoreboardCompact" + teamName + "ColumnIcon" + resIndex, scoreboard )
			compactIcon.SetImage( icon )
			if ( !highlight )
				compactIcon.SetAlpha( 127 )
			file.compactHeaderIcons.append( { icon = compactIcon, team = team, resIndex = resIndex } )
		}
	}

	file.columnLabels[ varName ] <- HudElement( "ScoreboardColumnLabels" + resIndex, scoreboard )
	file.columnLabels[ varName ].SetText( headerString )

	local hudElement = HudElement( "ScoreboardEnemyTeamDataColumnLine" + resIndex, scoreboard )
	file.enemyColumnLines.AddElement( hudElement )
	file.columnLines.append( hudElement )
	file.columnLines.append( HudElement( "ScoreboardMyTeamDataColumnLine" + resIndex, scoreboard ) )

	file.nameEndColumn = file.columnLines[file.columnLines.len()-1]

	if ( highlight )
		file.columnLabels[ varName ].SetColor( file.header_highlight_color )
	else
		file.columnLabels[ varName ].SetColor( file.header_default_color )

	file.highlightColumns[ varName ] <- highlight

	local labelWidth = max( minWidth, file.columnLabels[ varName ].GetWidth() )

	file.columnLabelsWidths[ varName ] <- labelWidth
	file.columnLabelsIndexes[ varName ] <- resIndex
	file.columnLabelsUpdateFuncs[ varName ] <- updateFunc
	file.columnLabelsLocalize[ varName ] <- columnLocalize
}

function InitScoreboard()
{
	// Survival never shows the scoreboard (see ShowScoreboard), and its two team groups cannot hold the Survival teams
	if ( GAMETYPE == SCOREBOARD_GAMETYPE_SURVIVAL )
		return

	thread InitScoreboard_Think()
}

function InitScoreboard_Think()
{
	local localPlayer = GetLocalClientPlayer()
	local isMultiTeam = Scoreboard_IsMultiTeamMode()
	local myTeam
	local enemyTeam
	if ( isMultiTeam )
	{
		// The multi team board lists every team as a group of rows (see InitScoreboardGroups). Its two blocks of rows and
		// its two big scores are not two teams, and the local player can be on any team: they are filed under the two
		// stock team numbers, the first block and the local team's score under the IMC's.
		myTeam = TEAM_IMC
		enemyTeam = TEAM_MILITIA
	}
	else
	{
		myTeam = localPlayer.GetTeam()
		enemyTeam = GetEnemyTeam( myTeam )
	}

	local mapName
	if ( GetCinematicMode() )
		mapName = GetCampaignMapDisplayName( GetMapName() )
	else
		mapName = GetMapDisplayName( GetMapName() )

	local numTeamPlayers = min( GetNumTeamPlayers(), SCOREBOARD_COMPACT_MAX_TEAM_ROWS )
	file.compact <- numTeamPlayers > SCOREBOARD_STOCK_MAX_TEAM_ROWS
	file.compactHeaderIcons <- []	// { icon, team, resIndex (-1: connection) }, placed by PlaceCompactHeaderIcons
	// res group name -> team of its rows; co-op lists one team, and the compact board has no column for the other
	if ( GAMETYPE == COOPERATIVE )
		file.compactTeams <- { MyTeam = myTeam }
	else
		file.compactTeams <- { MyTeam = myTeam, EnemyTeam = enemyTeam }

	file.numScoreColums <- 0
	file.header_default_color <- [155, 178, 194]
	file.header_highlight_color <- [204, 234, 255]
	file.data_default_color <- [155, 178, 194]
	file.data_highlight_color <- [230, 230, 230]

	local scoreboard = HudElement( "Scoreboard" )
	file.scoreboard <- scoreboard

	file.background <- HudElement( "ScoreboardBackground", scoreboard )
	if ( isMultiTeam )
	{
		// LayoutScoreboardGroups sizes it for the groups
		file.background.SetImage( "HUD/white" )
		file.background.SetColor( 0, 0, 0, 240 )
	}
	else if ( numTeamPlayers > 6 )
	{
		file.background.SetImage( "HUD/white" )
		file.background.SetColor( 0, 0, 0, 240 )
		file.background.SetHeight( level.screenSize[1] * 0.875 )
		file.background.SetY( -18 )
	}
	else if ( GAMETYPE == COOPERATIVE && numTeamPlayers > 4 )
	{
		// 5 or 6 rows: the wave block (see InitCoopScoreboard) hangs under the last row and needs the height the 7+ row board has
		file.background.SetHeight( level.screenSize[1] * 0.875 )
		file.background.SetY( -18 )
	}

	file.header <- {}
	file.header.background <- HudElement( "ScoreboardHeaderBackground", scoreboard )
	file.header.gametypeAndMap <- HudElement( "ScoreboardGametypeAndMap", scoreboard )
	file.header.gametypeAndMap.SetText( "#VAR_DASH_VAR", GAMETYPE_TEXT[ GAMETYPE ], mapName )
	file.header.gametypeDesc <- HudElement( "ScoreboardHeaderGametypeDesc", scoreboard )
	file.header.gametypeDesc.SetText( GAMETYPE_DESC[ GAMETYPE ] )
	file.header.lossProtection <- HudElement( "ScoreboardLossProtection", scoreboard )

	file.teamElems <- {}
	file.teamElems[myTeam] <- {}
	file.teamElems[myTeam].logo <- HudElement( "ScoreboardMyTeamLogo", scoreboard )
	file.teamElems[myTeam].score <- HudElement( "ScoreboardMyTeamScore", scoreboard )

	file.teamElems[enemyTeam] <- {}
	file.teamElems[enemyTeam].logo <- HudElement( "ScoreboardEnemyTeamLogo", scoreboard )
	file.teamElems[enemyTeam].score <- HudElement( "ScoreboardEnemyTeamScore", scoreboard )

	file.teamElems[TEAM_IMC].logo.SetImage( "../ui/scoreboard_imc_logo" )
	file.teamElems[TEAM_MILITIA].logo.SetImage( "../ui/scoreboard_mcorp_logo" )

	if ( isMultiTeam )
		InitScoreboardGroups( scoreboard )

	file.columnIconBackgrounds <- {}
	file.columnIcons <- {}
	file.columnLabels <- {}
	file.columnLabelsWidths <- {}
	file.columnLabelsIndexes <- {}
	file.columnLabelsUpdateFuncs <- {}
	file.columnLabelsLocalize <- {}

	InitColumnLines( scoreboard )

	file.highlightColumns <- {}

	file.nameEndColumn <- null

	if ( GAMETYPE == COOPERATIVE )
		InitCoopScoreboard( scoreboard, numTeamPlayers )

	AddColumnsForGameMode( scoreboard )

	if ( isMultiTeam )
		InitScoreboardGroupTotals( scoreboard )

	file.playerElems <- {}
	file.playerElems[myTeam] <- []
	file.playerElems[enemyTeam] <- []

	local teams = [ myTeam, enemyTeam ]
	local prefix

	foreach ( team in teams )
	{
		if ( team == myTeam )
			prefix = file.compact ? "ScoreboardCompactTeammate" : "ScoreboardTeammate"
		else
			prefix = file.compact ? "ScoreboardCompactOpponent" : "ScoreboardOpponent"

		for ( local elem = 0; elem < numTeamPlayers; elem++  )
		{
			local elemNum = elem.tostring()

			local table = {}
			table.background <- HudElement( prefix + "Background" + elemNum, scoreboard )
			table.selection <- HudElement( prefix + "Selection" + elemNum, scoreboard )
			table.playerNumber <- HudElement( prefix + "PlayerNumber" + elemNum, scoreboard )
			if( GAMETYPE != COOPERATIVE )
				table.playerNumber.SetWidth( 0 )
			table.status <- HudElement( prefix + "Status" + elemNum, scoreboard )
			local art = HudElement( prefix + "Art" + elemNum, scoreboard )
			if ( file.compact )
				table.artImage <- art	// a plain ImagePanel in the compact rows (hudscoreboard.res)
			else
				table.artImage <- HudElement( "ArtImage", art )

			table.lvl <- HudElement( prefix + "Lvl" + elemNum, scoreboard )
			table.name <- HudElement( prefix + "Name" + elemNum, scoreboard )
			table.mic <- HudElement( prefix + "Mic" + elemNum, scoreboard )
			table.leader <- HudElement( prefix + "PartyLeader" + elemNum, scoreboard )
			table.connection <- HudElement( prefix + "Connection" + elemNum, scoreboard )
			if ( file.developer )
				table.ping <- HudElement( prefix + "Ping" + elemNum, scoreboard )

			foreach( varName, elem in file.columnLabels )
			{
				Assert( !( varName in table ) )

				local resIndex = file.columnLabelsIndexes[ varName ].tostring()
				local width = file.columnLabelsWidths[ varName ]
				if ( file.compact )
					width = (SCOREBOARD_COMPACT_COLUMN_WIDTH * level.screenSize[1] / 480.0).tointeger()

				table[varName] <- HudElement( prefix + "Column" + resIndex + "_" + elemNum, scoreboard )
				table[varName].SetWidth( width )

				if ( file.highlightColumns[varName] )
					table[varName].SetColor( file.data_highlight_color )
				else
				{
					table[varName].SetColor( file.data_default_color )
					file.columnIcons[varName].SetAlpha( 127 )
				}
			}

			local compactHeight = null
			if ( isMultiTeam )
				compactHeight = file.groups.rowHeight
			else if ( numTeamPlayers > 8 && !file.compact )
				compactHeight = (SCOREBOARD_PLAYER_HEIGHT_9V9 * level.screenSize[1] / 480.0).tointeger()

			if ( compactHeight != null )
			{
				table.background.SetHeight( compactHeight )
				table.selection.SetHeight( compactHeight )
				table.playerNumber.SetHeight( compactHeight )
				table.status.SetHeight( compactHeight )
				art.SetHeight( compactHeight )
				table.lvl.SetHeight( compactHeight )
				table.name.SetHeight( compactHeight )
				table.mic.SetHeight( compactHeight )
				table.leader.SetHeight( compactHeight )
				table.connection.SetHeight( compactHeight )
				if ( file.developer )
					table.ping.SetHeight( compactHeight )

				foreach ( varName, columnElem in file.columnLabels )
					table[varName].SetHeight( compactHeight )
			}

			if ( isMultiTeam )
				InitScoreboardGroupRow( table, art )

			file.playerElems[team].append( table )
		}
	}

	if ( isMultiTeam )
	{
		// the rows in the order the groups take them: those of the first block, then those of the second
		file.groups.rows.extend( file.playerElems[myTeam] )
		file.groups.rows.extend( file.playerElems[enemyTeam] )
		file.groups.rowWidth = file.groups.rows[0].background.GetWidth()
	}

	file.header.gametypeAndMap.Show()
	file.header.gametypeDesc.Show()

	file.teamElems[myTeam].logo.Show()
	file.teamElems[myTeam].score.Show()
	file.teamElems[enemyTeam].logo.Show()
	file.teamElems[enemyTeam].score.Show()

	foreach( elem in file.columnIconBackgrounds )
		elem.Show()

	foreach( elem in file.columnIcons )
		elem.Show()

	foreach( elem in file.columnLabels )
		elem.Show()

	// a column line runs down a whole block of rows: the multi team board has headings and gaps in its blocks
	foreach( elem in file.columnLines )
	{
		if ( isMultiTeam )
			elem.Hide()
		else
			elem.Show()
	}

	if ( file.compact )
		InitCompactLayout( scoreboard, numTeamPlayers, myTeam )

	file.gamepadButtons <- []
	file.gamepadButtons.append( HudElement( "ScoreboardGamepadFooterButton0", scoreboard ) )
	//file.gamepadButtons.append( HudElement( "ScoreboardGamepadFooterButton1", scoreboard ) )

	file.gamepadButtons.append( HudElement( "ScoreboardKeyboardFooterButton0", scoreboard ) )
	file.gamepadButtons.append( HudElement( "ScoreboardKeyboardFooterButton1", scoreboard ) )
	file.gamepadButtons.append( HudElement( "ScoreboardKeyboardFooterButton2", scoreboard ) )

	foreach ( button in file.gamepadButtons )
		button.EnableKeyBindingIcons()

	//delaythread(2) ShowScoreboard()
}

function ShowScoreboard()
{
	if ( GAMETYPE == SCOREBOARD_GAMETYPE_SURVIVAL )
		return

	if ( file.showingScoreboard )
		return

	file.showingScoreboard = true

	local localPlayer = GetLocalClientPlayer()
	local myTeam = localPlayer.GetTeam()
	local enemyTeam = Scoreboard_IsMultiTeamMode() ? TEAM_UNASSIGNED : GetEnemyTeam( myTeam ) // the multi team board has no enemy team, see ShowScoreboardGroups

	local localPlayerPlayingRanked = PlayerPlayingRanked( localPlayer )
	UpdateClientHudVisibility( localPlayer )

	if ( !IsValid( file.selectedPlayer ) )
		file.selectedPlayer = localPlayer
	SetScoreboardPlayer( file.selectedPlayer )

	EndSignal( file, "OnHideScoreboard" )
	UpdateMainHudVisibility( localPlayer, 0.0 )
	HideScriptHUD( localPlayer )
	SetCrosshairPriorityState( crosshairPriorityLevel.MENU, CROSSHAIR_STATE_HIDE_ALL )
	ColorCorrection_SetExclusive( file.menuColorCorrection, true )
	ColorCorrection_SetWeight( file.menuColorCorrection, 1.0 )

	if ( Scoreboard_IsMultiTeamMode() )
	{
		ShowScoreboardGroups( localPlayerPlayingRanked )
		return
	}

	local screenSize = Hud.GetScreenSize()
	local resMultiplier = screenSize[1] / 480.0

	local numTeamPlayers = min( GetNumTeamPlayers(), SCOREBOARD_COMPACT_MAX_TEAM_ROWS )
	local playerHeightUnits = numTeamPlayers > 8 ? SCOREBOARD_PLAYER_HEIGHT_9V9 : SCOREBOARD_PLAYER_HEIGHT
	if ( file.compact )
		playerHeightUnits = SCOREBOARD_PLAYER_HEIGHT_COMPACT
	local playerSeperatorHeight = (SCOREBOARD_PLAYER_SEPARATOR_HEIGHT * resMultiplier).tointeger()
	local playerHeight = (playerHeightUnits * resMultiplier).tointeger()
	local teamSeparatorHeight = (8 * resMultiplier).tointeger()
	local teamGroupGap = IsFFABased() ? 0 : 5
	local losingTeamYOffset = ((((playerHeightUnits + SCOREBOARD_PLAYER_SEPARATOR_HEIGHT) * numTeamPlayers) + teamGroupGap) * resMultiplier).tointeger()

	file.background.Show()
	file.header.background.Show()
	if ( level.hasMatchLossProtection )
		file.header.lossProtection.Show()
	else
		file.header.lossProtection.Hide()

	local headerHeight = file.header.background.GetHeight()
	local teamHeight = (playerHeight + playerSeperatorHeight) * numTeamPlayers - playerSeperatorHeight

	foreach ( line in file.columnLines )
		line.SetHeight( teamHeight )

	if( GAMETYPE == COOPERATIVE )
		file.enemyColumnLines.Hide()

	local index
	local elemTable

	local teamPlayers = {}
	teamPlayers[myTeam] <- []
	teamPlayers[enemyTeam] <- []

	local teamColors = {}
	teamColors[myTeam] <- FRIENDLY_COLOR
	teamColors[enemyTeam] <- ENEMY_COLOR

	local playerSlotFilledEven = {}
	playerSlotFilledEven[myTeam] <- SCOREBOARD_MATERIAL_FRIENDLY_PLAYER_EVEN
	playerSlotFilledEven[enemyTeam] <- SCOREBOARD_MATERIAL_ENEMY_PLAYER_EVEN

	local playerSlotFilledOdd = {}
	playerSlotFilledOdd[myTeam] <- SCOREBOARD_MATERIAL_FRIENDLY_PLAYER_ODD
	playerSlotFilledOdd[enemyTeam] <- SCOREBOARD_MATERIAL_ENEMY_PLAYER_ODD

	local playerSlotEmpty = {}
	playerSlotEmpty[myTeam] <- SCOREBOARD_MATERIAL_FRIENDLY_SLOT
	playerSlotEmpty[enemyTeam] <- SCOREBOARD_MATERIAL_ENEMY_SLOT

	if ( IsFFABased() )
	{
		// The second HUD group is rows 10-18 in FFA, not an enemy team.
		teamColors[enemyTeam] = teamColors[myTeam]
		playerSlotFilledEven[enemyTeam] = playerSlotFilledEven[myTeam]
		playerSlotFilledOdd[enemyTeam] = playerSlotFilledOdd[myTeam]
		playerSlotEmpty[enemyTeam] = playerSlotEmpty[myTeam]
	}

	local teamScore = {}
	teamScore[myTeam] <- []
	teamScore[enemyTeam] <- []

	local winningTeam
	local losingTeam
	local nameMeasureElem = file.playerElems[myTeam][0].name
	local compareFunc = GetScoreboardCompareFunc( localPlayer )

	file.scoreboard.Show()

	for ( ;; )
	{
		localPlayer = GetLocalClientPlayer()
		myTeam = localPlayer.GetTeam()
		enemyTeam = GetEnemyTeam( myTeam )

		local data_highlight_bg_color = {}
		data_highlight_bg_color[myTeam] <- [0, 138, 166]
		data_highlight_bg_color[enemyTeam] <- [156, 71, 6]
		if ( IsFFABased() )
			data_highlight_bg_color[enemyTeam] = data_highlight_bg_color[myTeam]

		local sortedPlayers = GetSortedPlayers( compareFunc, null )
		if ( IsFFABased() )
		{
			teamPlayers[myTeam] = []
			teamPlayers[enemyTeam] = []

			// The scoreboard resource has two columns of nine rows. FFA puts every
			// player on one gameplay team, so split the globally sorted player list
			// across the two visual columns instead of overflowing the first one.
			local rowsPerColumn = file.playerElems[myTeam].len()
			foreach ( playerIndex, player in sortedPlayers )
			{
				if ( playerIndex < rowsPerColumn )
					teamPlayers[myTeam].append( player )
				else if ( playerIndex < rowsPerColumn * 2 )
					teamPlayers[enemyTeam].append( player )
			}
		}
		else
		{
			teamPlayers[myTeam] = GetSortedPlayers( compareFunc, myTeam )
			teamPlayers[enemyTeam] = GetSortedPlayers( compareFunc, enemyTeam )
		}

		Assert( file.showingScoreboard )
		if ( !IsValid( file.selectedPlayer ) )
		{
			if ( IsValid( file.nextPlayer ) )
				file.selectedPlayer = file.nextPlayer
			else
				file.selectedPlayer = localPlayer
			SetScoreboardPlayer( file.selectedPlayer )
		}

		if ( IsRoundBased() )
		{
			if( GAMETYPE == COOPERATIVE )
				teamScore[myTeam] <- level.nv.TDCurrentTeamScore
			else
				teamScore[myTeam] <- GameRules.GetTeamScore2( myTeam )
			teamScore[enemyTeam] <- GameRules.GetTeamScore2( enemyTeam )
		}
		else
		{
			teamScore[myTeam] <- GameRules.GetTeamScore( myTeam )
			teamScore[enemyTeam] <- GameRules.GetTeamScore( enemyTeam )
		}

		if ( GAMETYPE == COOPERATIVE )
		{
			winningTeam = level.nv.attackingTeam
			losingTeam = GetOtherTeam( winningTeam )

			if ( file.compact )
			{
				// the frame only: the texture's panels fit the 4 row board (UpdateCoopCompactLayout draws this board's)
				file.background.SetImage( "hud/white" )
				file.background.SetColor( [ 0, 0, 0, SCOREBOARD_COOP_FRAME_ALPHA ] )
			}
			else
			{
				file.background.SetImage( SCOREBOARD_MATERIAL_COOP_BACKGROUND )
			}

			file.teamElems[losingTeam].logo.Hide()
			file.teamElems[losingTeam].score.Hide()
			local waveNumber = level.nv.TDCurrWave

			file.CoopWaveContinuesRemaining.Show()
			file.CoopWaveContinuesCount.SetText( Coop_GetNumRestartsLeft().tostring() )
			file.CoopWaveContinuesCount.Show()

			if ( waveNumber != null && level.nv.TDScoreboardDisplayWaveInfo == true )
			{
				local waveName = GetWaveNameStrByID( level.nv.TDCurrWaveNameID )
				if ( waveName == null || waveName == "" )
					waveName = "Wave Info"

				local waveNumberString = level.waveNumberToString[ min( waveNumber-1, level.waveNumberToString.len()-1 ) ]

				file.CoopWaveNumber.SetText( waveNumberString )
				file.CoopWaveNumber.Show()
				file.CoopWaveName.SetText( waveName )
				file.CoopWaveName.Show()
				file.CoopWaveRemainingEnemies.Show()
				UpdateWaveEnemyTypes()
			}
			else
			{
				file.CoopWaveNumber.Hide()
				file.CoopWaveName.Hide()
				file.CoopWaveRemainingEnemies.Hide()

				HideAllWaveEnemyTypeElems()
			}

			if ( Coop_IsGameOver() )
			{
				file.CoopWaveNumber.Hide()
				file.CoopWaveName.Hide()
				file.CoopWaveRemainingEnemies.Hide()

				local eogDesc
				if ( IsWinningTeam( localPlayer.GetTeam() ) )
					file.header.gametypeDesc.SetText( "#COOP_EOG_VICTORY_SCOREBOARD_DESC", level.lastWaveIdx, level.nv.TDNumWaves )
				else
					file.header.gametypeDesc.SetText( "#COOP_EOG_DEFEAT_SCOREBOARD_DESC", (level.lastWaveIdx - 1 ), level.nv.TDNumWaves )
				HideAllWaveEnemyTypeElems()
			}

			if ( file.compact )
				UpdateCoopCompactLayout()
		}
		else if ( teamScore[myTeam] >= teamScore[enemyTeam] )
		{
			winningTeam = myTeam
			losingTeam = enemyTeam
		}
		else
		{
			winningTeam = enemyTeam
			losingTeam = myTeam
		}

		if ( IsFFABased() )
		{
			file.teamElems[myTeam].logo.SetImage( GetCharacterFaceImage( localPlayer ) )
			file.teamElems[myTeam].score.SetText( localPlayer.GetAssaultScore().tostring() )

			local leadingOpponent = GetLeadingOpponent( localPlayer )

			local winnerImage = "HUD/coop/coop_char_dead"
			local winnerScore = "#STATS_NOT_APPLICABLE"

			if ( leadingOpponent )
			{
				winnerImage = GetCharacterFaceImage( leadingOpponent )
				winnerScore = leadingOpponent.GetAssaultScore().tostring()
			}

			file.teamElems[enemyTeam].logo.SetImage( winnerImage )
			file.teamElems[enemyTeam].logo.SetColor( 255, 110, 0, 255 )
			file.teamElems[enemyTeam].score.SetText( winnerScore )
		}
		else
		{
			file.teamElems[winningTeam].score.SetText( teamScore[winningTeam].tostring() )
			file.teamElems[losingTeam].score.SetText( teamScore[losingTeam].tostring() )
		}

		file.teamElems[winningTeam].score.SetPos( 0, -headerHeight )
		if ( file.compact )
		{
			file.teamElems[losingTeam].score.SetPos( -file.compactTeamOffset, -headerHeight )
			PlaceCompactHeaderIcons()
		}
		else
		{
			file.teamElems[losingTeam].score.SetPos( 0, -headerHeight - losingTeamYOffset )
		}

		local allPlayers = []
		local selectedPlayerIndex = 0

		foreach ( team, players in teamPlayers )
		{
			index = 0

			local playersForDisplay = players
			if ( GAMETYPE == TITAN_BRAWL_AUTO )
			{
				playersForDisplay = players.slice( 0 )
				playersForDisplay.extend( TitanBrawlAuto_GetRosterForDisplay( team ) )
			}

			foreach ( player in playersForDisplay )
			{
				elemTable = file.playerElems[team][index]

				if ( index % 2 == 0 )
					elemTable.background.SetImage( playerSlotFilledEven[team] )
				else
					elemTable.background.SetImage( playerSlotFilledOdd[team] )

			local isAutoTitanEntry = TitanBrawlAuto_IsRosterEntry( player )

				if ( !isAutoTitanEntry && player == file.selectedPlayer )
				{
					elemTable.selection.Show()
					selectedPlayerIndex = allPlayers.len()
				}
				else
				{
					elemTable.selection.Hide()
				}

				if ( !isAutoTitanEntry )
					allPlayers.append( player )

				elemTable.background.Show()
				if ( file.compact )
					PlaceCompactRowIcons( elemTable )

				if ( isAutoTitanEntry )
				{
					TitanBrawlAuto_FillScoreboardRow( elemTable, player, team, data_highlight_bg_color, nameMeasureElem )
					index++
					if ( index >= file.playerElems[team].len() )
						break
					continue
				}

				UpdateScoreboardPlayerRow( elemTable, player, localPlayer, localPlayerPlayingRanked, nameMeasureElem, data_highlight_bg_color[team] )

				index++

				if ( index >= file.playerElems[team].len() )
					break
			}

			//
			{
				local loadingCount = GetTeamPendingPlayersLoading( team )
				local connectingCount = GetTeamPendingPlayersConnecting( team )
				local reservedCount = GetTeamPendingPlayersReserved( team )
				local numDone = 0
				for ( local idx = 0; idx < (reservedCount + connectingCount + loadingCount); idx++ )
				{
					if ( index >= file.playerElems[team].len() )
						continue

					elemTable = file.playerElems[team][index]
					foreach( elem in elemTable )
						elem.Hide()
					elemTable.background.SetImage( playerSlotEmpty[team] )
					elemTable.background.Show()
					elemTable.name.Show()

					if ( numDone < loadingCount )
					{
						elemTable.name.SetText( "#PENDING_PLAYER_STATUS_LOADING" )
						local cb = 100.0 + 80.0 * GetPulseFrac( 0.6, (index * 0.11) )
						elemTable.name.SetColor( cb, cb, cb, 255 )
					}
					else if ( numDone < (loadingCount + connectingCount) )
					{
						elemTable.name.SetText( "#PENDING_PLAYER_STATUS_CONNECTING" )
						local cb = 90.0 + 80.0 * GetPulseFrac( 0.6, (index * 0.11) )
						elemTable.name.SetColor( cb, cb, cb, 255 )
					}
					else
					{
						// Reserved:
						elemTable.name.SetText( "#PENDING_PLAYER_STATUS_CONNECTING" )
						local cb = 80
						elemTable.name.SetColor( cb, cb, cb, 255 )
					}

					numDone++
					index++
				}
			}

			while ( index < file.playerElems[team].len() )
			{
				elemTable = file.playerElems[team][index]

				foreach( elem in elemTable )
					elem.Hide()

				if ( GAMETYPE != COOPERATIVE || team == winningTeam )
				{
					elemTable.background.SetImage( playerSlotEmpty[team] )
					elemTable.background.Show()
				}

				index++
			}
		}

		if ( allPlayers.len() )
		{
			file.prevPlayer = allPlayers[ (selectedPlayerIndex + allPlayers.len() - 1) % allPlayers.len() ]
			file.nextPlayer = allPlayers[ (selectedPlayerIndex + 1) % allPlayers.len() ]
		}
		else
		{
			file.prevPlayer = file.selectedPlayer
			file.nextPlayer = file.selectedPlayer
		}

		if ( GameMode_IsDefined( GAMETYPE ) )
		{
			if ( GameMode_GetAttackDesc( GAMETYPE ) != "" && myTeam == level.nv.attackingTeam )
				file.header.gametypeDesc.SetText( GameMode_GetAttackDesc( GAMETYPE ) )

			if ( GameMode_GetDefendDesc( GAMETYPE ) != "" && myTeam != level.nv.attackingTeam )
				file.header.gametypeDesc.SetText( GameMode_GetDefendDesc( GAMETYPE ) )
		}

		teamPlayers[myTeam].clear()
		teamPlayers[enemyTeam].clear()

		UpdateScoreboardFooterButtons()

		wait 0
	}
}

// Fills a row of the board with a player. highlightBGColor is the background of the highlighted columns.
function UpdateScoreboardPlayerRow( elemTable, player, localPlayer, localPlayerPlayingRanked, nameMeasureElem, highlightBGColor )
{
	if ( GetGameState() == eGameState.Epilogue && player.GetParent() && player.GetParent().GetSignifierName() == "npc_dropship" )
	{
		file.evacPlayers[ player.GetEntIndex() ] <- true
	}

	if ( GAMETYPE == COOPERATIVE )
	{
		local playerIndex = player.GetEntIndex()
		Assert( playerIndex > 0 && playerIndex <= R1D_SCRIPT_MAX_COOP_PLAYERS )

		// only four player number materials exist (p1 - p4); players past the fourth reuse them in turn
		playerIndex = GetPlayerIconIndex( player ) + 1

		elemTable.playerNumber.SetImage( "hud/coop/scoreboard_coop_p" + playerIndex )
		elemTable.playerNumber.Show()
	}
	//-------------------
	// Update player icon
	//-------------------

	local hasActiveNonTitanBurnCard = DoesPlayerHaveActiveNonTitanBurnCard( player )
	local hasActiveTitanBurnCard = DoesPlayerHaveActiveTitanBurnCard( player )
	local isPlayerOnLocalTeam = ShouldPreventFriendlyFire( player, GetLocalViewPlayer() )

	if ( !IsAlive( player ) )
	{
		if ( player.GetPetTitan() )
		{
			if( hasActiveTitanBurnCard )
			{
				if( isPlayerOnLocalTeam )
					elemTable.status.SetImage( SCOREBOARD_MATERIAL_STATUS_DEAD_WITH_PET_BURN )
				else
					elemTable.status.SetImage( SCOREBOARD_MATERIAL_STATUS_DEAD_WITH_PET_BURN_ENEMY )
			}
			else
			{
				elemTable.status.SetImage( SCOREBOARD_MATERIAL_STATUS_DEAD_WITH_PET )
			}
		}
		else
			elemTable.status.SetImage( SCOREBOARD_MATERIAL_STATUS_DEAD )
	}
	else if ( player.GetEntIndex() in file.evacPlayers )
	{
		elemTable.status.SetImage( SCOREBOARD_MATERIAL_STATUS_EVAC )
	}
	else if ( player.GetPetTitan() )
	{
		if( hasActiveTitanBurnCard )
		{
			if( isPlayerOnLocalTeam )
				elemTable.status.SetImage( SCOREBOARD_MATERIAL_STATUS_ALIVE_WITH_PET_TITAN_BURN )
			else
				elemTable.status.SetImage( SCOREBOARD_MATERIAL_STATUS_ALIVE_WITH_PET_TITAN_BURN_ENEMY )
		}
		else if ( hasActiveNonTitanBurnCard )
		{
			if( isPlayerOnLocalTeam )
				elemTable.status.SetImage( SCOREBOARD_MATERIAL_STATUS_ALIVE_WITH_PET_PILOT_BURN )
			else
				elemTable.status.SetImage( SCOREBOARD_MATERIAL_STATUS_ALIVE_WITH_PET_PILOT_BURN_ENEMY )
		}
		else
		{
			elemTable.status.SetImage( SCOREBOARD_MATERIAL_STATUS_ALIVE_WITH_PET )
		}
	}
	else if ( player.IsTitan() )
	{
		if( hasActiveTitanBurnCard )
		{
			if( isPlayerOnLocalTeam )
				elemTable.status.SetImage( SCOREBOARD_MATERIAL_STATUS_TITAN_BURN )
			else
				elemTable.status.SetImage( SCOREBOARD_MATERIAL_STATUS_TITAN_BURN_ENEMY )
		}
		else
		{
			elemTable.status.SetImage( SCOREBOARD_MATERIAL_STATUS_TITAN )
		}
	}
	else
	{
		if( hasActiveNonTitanBurnCard )
		{
			if( isPlayerOnLocalTeam )
				elemTable.status.SetImage( SCOREBOARD_MATERIAL_STATUS_PILOT_BURN )
			else
				elemTable.status.SetImage( SCOREBOARD_MATERIAL_STATUS_PILOT_BURN_ENEMY )
		}
		else
		{
			elemTable.status.SetImage( SCOREBOARD_MATERIAL_STATUS_PILOT )
		}
	}

	if ( GetPartyLeader() == player )
		elemTable.leader.Show()
	else
		elemTable.leader.Hide()

	elemTable.status.Show()

	// Update player level number
	local lvl = GetLevel( player )
	if ( lvl != null )
	{
		elemTable.lvl.SetText( lvl.tostring() )
		elemTable.lvl.Show()
	}

	// Update player name and color
	local name = player.GetPlayerName()
	if ( player.HasBadReputation() )
		name = "* " + name

	elemTable.name.SetText( name )

	local rankImage
	if ( localPlayerPlayingRanked && PlayerPlayingRanked( player ) )
	{
		rankImage =  GetRankImage( GetPlayerRank( player ) )
	}
	else
	{
		rankImage =  GetPlayerGenIcon( player )
	}
	elemTable.artImage.SetImage( rankImage )
	elemTable.artImage.Show()

	if ( player == localPlayer )
	{
		elemTable.name.SetColor( LOCALPLAYER_NAME_COLOR, 255 )
	}
	else
	{
		if ( !IsPrivateMatch() && IsPartyMember( player ) )
		{
			elemTable.name.SetColor( 179, 255, 204, 255 )
		}
		else
		{
			elemTable.name.SetColor( [230, 230, 230, 255] )
		}
	}

	elemTable.name.Show()
	elemTable.name.SetWidth( GetScoreboardNameWidth( nameMeasureElem ) )

	// Update MIC/Talking icon state
	if ( player.HasMic() )
	{
		if ( player.IsMuted() )
			elemTable.mic.SetImage( SCOREBOARD_MATERIAL_MIC_MUTED )
		else if ( player.InPartyChat() )
			elemTable.mic.SetImage( SCOREBOARD_MATERIAL_MIC_PARTYCHAT )
		else if ( player.IsTalking() )
			elemTable.mic.SetImage( SCOREBOARD_MATERIAL_MIC_ACTIVE )
		else
			elemTable.mic.SetImage( SCOREBOARD_MATERIAL_MIC_INACTIVE )

		elemTable.mic.Show()
	}
	else
	{
		elemTable.mic.Hide()
	}

	// Update connection icon
	local ping = player.GetPing()

	if ( !Durango_IsDurango() )
	{
		elemTable.connection.SetText( ping.tostring() )
	}
	else
	{
		elemTable.connection.SetImage( GetConnectionImage( ping ) )

		if ( file.developer )
		{
			elemTable.ping.SetText( ping.tostring() )
			elemTable.ping.Show()
		}
	}
	elemTable.connection.Show()

	// Update column data
	foreach( varName, hudElem in file.columnLabels )
	{
		if ( !( varName in elemTable ) )
			continue

		local val = file.columnLabelsUpdateFuncs[ varName ]( player )
		elemTable[ varName ].SetText( file.columnLabelsLocalize[ varName ], val, "" )

		// Set colors based on highlight status and current team
		if ( file.highlightColumns[varName] )
		{
			elemTable[ varName ].SetColor( file.data_highlight_color )
			elemTable[ varName ].SetColorBG( highlightBGColor )
		}
		else
		{
			elemTable[ varName ].SetColor( file.data_default_color )
			elemTable[ varName ].SetColorBG( [0,0,0,0] ) // Clear background for non-highlighted
		}

		elemTable[ varName ].Show()
	}
}

function UpdateScoreboardFooterButtons()
{
	local i = 0
	foreach ( button in file.gamepadButtons )
	{
		if ( i > 0 && !GetConVarBool( "delta_hud_misc_changes" ) )
			button.Hide()
		else
			button.Show()

		i++
	}
}

// The board of the multi team modes (Fireteam, Wingman FFA). Every team is a group of rows, one row per seat of the team,
// under a heading with the team's name and the team's totals of the score columns. The groups are in one column, best
// team first: the stock columns leave a name no room in half the width of a 4:3 screen. Beside each group, where the stock
// board has its two big scores, are the team's score, logo and name; a line runs between the names and the score columns
// of the group's rows. The group of the local player's team has the friendly colors, the others the enemy colors.
//
// The groups use the two blocks of rows of hudscoreboard.res: the larger half of the groups is on the rows of the first
// block, the rest on those of the second. The resource hangs the rows of a block under one another from the block's big
// score, so that score (kept, with no text, as the anchor of the block) is put level with the block's first row and the
// first row of every further group is moved down by the room its heading takes. Everything else is placed from the top
// left of the header. All of that is in pixels.
function GetScoreboardGroupRowsPerBlock()
{
	return ( ( GetMultiTeamCount() + 1 ) / 2 ) * GetMultiTeamSize()
}

// Height of all the groups, in the unit of its arguments
function GetScoreboardGroupsHeight( groupCount, teamSize, rowHeight, headingHeight, gap, separator )
{
	local groupHeight = headingHeight + separator + teamSize * rowHeight + ( teamSize - 1 ) * separator
	return groupCount * groupHeight + ( groupCount - 1 ) * gap
}

function InitScoreboardGroups( scoreboard )
{
	local teamSize = GetMultiTeamSize()
	local groupCount = GetMultiTeamCount()
	Assert( groupCount <= SCOREBOARD_GROUP_HEADINGS, "hudscoreboard.res has " + SCOREBOARD_GROUP_HEADINGS + " group headings" )
	Assert( GetScoreboardGroupRowsPerBlock() <= SCOREBOARD_MAX_ROWS, "hudscoreboard.res has " + SCOREBOARD_MAX_ROWS + " rows per block" )

	local rowHeight = SCOREBOARD_GROUP_ROW_HEIGHT
	local headingHeight = SCOREBOARD_GROUP_HEADING_HEIGHT
	local gap = SCOREBOARD_GROUP_GAP
	if ( GetScoreboardGroupsHeight( groupCount, teamSize, rowHeight, headingHeight, gap, SCOREBOARD_PLAYER_SEPARATOR_HEIGHT ) > SCOREBOARD_GROUPS_MAX_HEIGHT )
	{
		rowHeight = SCOREBOARD_GROUP_ROW_HEIGHT_COMPACT
		headingHeight = SCOREBOARD_GROUP_HEADING_HEIGHT_COMPACT
		gap = SCOREBOARD_GROUP_GAP_COMPACT
	}

	local resMultiplier = Hud.GetScreenSize()[1] / 480.0

	local groups = {}
	groups.teamSize <- teamSize
	groups.groupCount <- groupCount
	groups.firstBlockGroups <- ( groupCount + 1 ) / 2
	groups.rowHeight <- (rowHeight * resMultiplier).tointeger()
	groups.headingHeight <- (headingHeight * resMultiplier).tointeger()
	groups.gap <- (gap * resMultiplier).tointeger()
	groups.separator <- max( 1, (SCOREBOARD_PLAYER_SEPARATOR_HEIGHT * resMultiplier).tointeger() )
	groups.iconScale <- rowHeight.tofloat() / SCOREBOARD_PLAYER_HEIGHT // below 1 the rows are lower than the stock ones
	groups.boardWidth <- file.background.GetWidth() // the widths the resource gives, see LayoutScoreboardGroups
	groups.rowWidth <- null
	groups.rows <- [] // filled by InitScoreboard_Think

	groups.headings <- []
	for ( local i = 0; i < groupCount; i++ )
	{
		local heading = {}
		heading.name <- HudElement( "ScoreboardGroupHeading" + i, scoreboard )
		heading.score <- HudElement( "ScoreboardGroupScore" + i, scoreboard )
		heading.logo <- HudElement( "ScoreboardGroupLogo" + i, scoreboard )
		heading.teamName <- HudElement( "ScoreboardGroupName" + i, scoreboard )
		heading.line <- HudElement( "ScoreboardGroupLine" + i, scoreboard )
		heading.lineY <- 0			// where its rows start, and their height: see LayoutScoreboardGroups
		heading.lineHeight <- 0
		heading.totals <- {}		// score column -> its total in the heading, see InitScoreboardGroupTotals
		foreach ( elem in [ heading.name, heading.score, heading.logo, heading.teamName, heading.line ] )
			elem.Show()
		groups.headings.append( heading )
	}
	groups.columnsX <- null		// where the score columns are, see LayoutScoreboardGroupColumns

	file.groups <- groups
}

// The totals of the score columns this mode's board has, which are added after InitScoreboardGroups
function InitScoreboardGroupTotals( scoreboard )
{
	foreach ( slot, heading in file.groups.headings )
	{
		foreach ( varName, resIndex in file.columnLabelsIndexes )
		{
			local total = HudElement( "ScoreboardGroupTotal" + slot + "_" + resIndex, scoreboard )
			total.SetHeight( file.groups.headingHeight )
			total.Show()
			heading.totals[ varName ] <- total
		}
	}
}

// In rows lower than the stock ones the icons get narrower with the row, to keep their shape
function InitScoreboardGroupRow( elemTable, art )
{
	local groups = file.groups
	if ( groups.iconScale >= 1.0 )
		return

	elemTable.mic.SetWidth( (elemTable.mic.GetWidth() * groups.iconScale).tointeger() )
	elemTable.status.SetWidth( (elemTable.status.GetWidth() * groups.iconScale).tointeger() )
	art.SetWidth( (art.GetWidth() * groups.iconScale).tointeger() )
	elemTable.artImage.SetSize( (elemTable.artImage.GetWidth() * groups.iconScale).tointeger(), groups.rowHeight )
}

function LayoutScoreboardGroups()
{
	local groups = file.groups
	local screenSize = Hud.GetScreenSize()
	local resMultiplier = screenSize[1] / 480.0

	// The stock board is wider than a 4:3 screen. The board gives up what does not fit, and every row and heading with it:
	// a row keeps its columns at its right end, so it is the name that gets shorter.
	local boardWidth = min( groups.boardWidth, screenSize[0] - (2 * SCOREBOARD_GROUPS_SCREEN_MARGIN * resMultiplier).tointeger() )
	local rowWidth = groups.rowWidth - ( groups.boardWidth - boardWidth )

	local headerHeight = file.header.background.GetHeight()
	local groupsHeight = GetScoreboardGroupsHeight( groups.groupCount, groups.teamSize, groups.rowHeight, groups.headingHeight, groups.gap, groups.separator )

	file.background.SetWidth( boardWidth )
	file.background.SetHeight( headerHeight + groupsHeight + (SCOREBOARD_GROUPS_BOTTOM_MARGIN * resMultiplier).tointeger() )
	file.header.background.SetWidth( boardWidth )

	// the rows start at the right edge of the big scores
	local rowX = file.teamElems[TEAM_IMC].score.GetWidth()

	// Positions are from the top left of the header, to the right and down. An element pinned to a top left corner, as the
	// headings and the big scores are, takes them negated. A row is pinned to the bottom of the row before it and takes
	// its distance from it.
	local y = headerHeight
	foreach ( slot, heading in groups.headings )
	{
		local groupTop = y
		heading.name.SetPos( -rowX, -y )
		heading.name.SetSize( rowWidth, groups.headingHeight )
		y += groups.headingHeight + groups.separator
		heading.lineY = y

		for ( local seat = 0; seat < groups.teamSize; seat++ )
		{
			local elemTable = groups.rows[ slot * groups.teamSize + seat ]
			elemTable.background.SetWidth( rowWidth )
			elemTable.selection.SetWidth( rowWidth )

			if ( seat > 0 )
				elemTable.background.SetPos( 0, groups.separator )
			else if ( slot == 0 )
				file.teamElems[TEAM_IMC].score.SetPos( 0, -y )
			else if ( slot == groups.firstBlockGroups )
				file.teamElems[TEAM_MILITIA].score.SetPos( 0, -y )
			else
				elemTable.background.SetPos( 0, groups.gap + groups.headingHeight + groups.separator )

			y += groups.rowHeight + groups.separator
		}

		heading.lineHeight = y - groups.separator - heading.lineY
		LayoutScoreboardGroupTeam( heading, groupTop, y - groups.separator - groupTop, rowX - groups.gap )
		y += groups.gap - groups.separator
	}

	groups.columnsX = null
}

// The team's score, logo and name, in the room left of a group: top and height of the group, and the width of the room.
// Stacked where the logo still gets two rows' height; otherwise (the many small groups of Wingman FFA) the score is beside
// the logo, and the name under both. The logos are square.
function LayoutScoreboardGroupTeam( heading, top, height, width )
{
	local groups = file.groups
	local nameHeight = groups.headingHeight
	local scoreHeight = groups.rowHeight

	local logoSize = min( height - nameHeight - scoreHeight, width )
	if ( logoSize >= 2 * groups.rowHeight )
	{
		heading.score.SetPos( 0, -top )
		heading.score.SetSize( width, scoreHeight )
		heading.logo.SetPos( -( width - logoSize ) / 2, -( top + scoreHeight ) )
		heading.logo.SetSize( logoSize, logoSize )
		heading.teamName.SetPos( 0, -( top + scoreHeight + logoSize ) )
	}
	else
	{
		logoSize = min( height - nameHeight, width / 2 )
		local scoreWidth = width - logoSize
		heading.score.SetPos( 0, -top )
		heading.score.SetSize( scoreWidth, logoSize )
		heading.logo.SetPos( -scoreWidth, -top )
		heading.logo.SetSize( logoSize, logoSize )
		heading.teamName.SetPos( 0, -( top + logoSize ) )
	}

	heading.teamName.SetSize( width, nameHeight )
}

// The line of each group and the totals in its heading go where the score columns are, which the header's column labels
// show (a row's columns are the same width as their label and hang from the same right edge). Those are placed by the
// engine once the board shows, so this runs every frame and only moves things when the columns moved.
function LayoutScoreboardGroupColumns()
{
	local groups = file.groups
	local headerX = file.header.background.GetAbsX()

	local columnsX = {}
	local changed = groups.columnsX == null
	foreach ( varName, label in file.columnLabels )
	{
		columnsX[ varName ] <- [ label.GetAbsX() - headerX, label.GetWidth() ]
		if ( !changed && ( columnsX[ varName ][0] != groups.columnsX[ varName ][0] || columnsX[ varName ][1] != groups.columnsX[ varName ][1] ) )
			changed = true
	}

	if ( !changed )
		return
	groups.columnsX = columnsX

	// the line is the stock one before the first score column, see AddColumnLabel
	local lineX = file.nameEndColumn.GetAbsX() - headerX
	foreach ( heading in groups.headings )
	{
		heading.line.SetPos( -lineX, -heading.lineY )
		heading.line.SetHeight( heading.lineHeight )

		local y = heading.lineY - groups.separator - groups.headingHeight
		foreach ( varName, total in heading.totals )
		{
			total.SetPos( -columnsX[ varName ][0], -y )
			total.SetWidth( columnsX[ varName ][1] )
		}
	}
}

// The team's totals of the score columns: the sum of what each of its players' rows shows
function UpdateScoreboardGroupTotals( heading, players )
{
	foreach ( varName, total in heading.totals )
	{
		local sum = 0
		foreach ( player in players )
			sum += file.columnLabelsUpdateFuncs[ varName ]( player )

		total.SetText( file.columnLabelsLocalize[ varName ], sum, "" )
	}
}

function ShowScoreboardGroups( localPlayerPlayingRanked )
{
	local groups = file.groups

	LayoutScoreboardGroups()

	file.background.Show()
	file.header.background.Show()
	if ( level.hasMatchLossProtection )
		file.header.lossProtection.Show()
	else
		file.header.lossProtection.Hide()

	local nameMeasureElem = groups.rows[0].name
	local friendlyHighlightColor = [0, 138, 166]
	local enemyHighlightColor = [156, 71, 6]

	file.scoreboard.Show()

	// The big scores stay as the anchors of the two blocks of rows (see above), with no text; each group has its own.
	foreach ( team in [ TEAM_IMC, TEAM_MILITIA ] )
	{
		file.teamElems[team].score.SetText( "" )
		file.teamElems[team].logo.Hide()
	}

	// The stock column lines run down a whole block of rows, through the headings and the gaps: each group has its own
	// line instead. A row's name is as wide as the distance to the first score column's line, though, and a hidden element
	// has no position: that line is shown with no height.
	file.nameEndColumn.SetHeight( 0 )
	file.nameEndColumn.Show()

	for ( ;; )
	{
		local localPlayer = GetLocalClientPlayer()
		local compareFunc = GetScoreboardCompareFunc( localPlayer )

		// The local player's group is his team's or, while he is on none of the teams, that of the player he watches
		local myTeam = localPlayer.GetTeam()
		if ( !IsMultiTeamNumber( myTeam ) )
			myTeam = GetMultiTeamViewTeam()

		Assert( file.showingScoreboard )
		if ( !IsValid( file.selectedPlayer ) )
		{
			if ( IsValid( file.nextPlayer ) )
				file.selectedPlayer = file.nextPlayer
			else
				file.selectedPlayer = localPlayer
			SetScoreboardPlayer( file.selectedPlayer )
		}

		local standings = GetMultiTeamStandings()
		LayoutScoreboardGroupColumns()

		local allPlayers = []
		local selectedPlayerIndex = 0

		foreach ( slot, standing in standings )
		{
			local isMyTeam = standing.team == myTeam
			local highlightColor = isMyTeam ? friendlyHighlightColor : enemyHighlightColor

			local heading = groups.headings[slot]
			heading.name.SetText( GetMultiTeamNameToken( standing.team ) )
			heading.name.SetColorBG( highlightColor )
			heading.score.SetText( standing.score.tostring() )
			heading.logo.SetImage( MultiTeam_GetTeamLogo( standing.team, isMyTeam ) )
			heading.teamName.SetText( GetMultiTeamNameToken( standing.team ) )
			UpdateScoreboardGroupTotals( heading, standing.players )

			standing.players.sort( compareFunc )

			for ( local seat = 0; seat < groups.teamSize; seat++ )
			{
				local elemTable = groups.rows[ slot * groups.teamSize + seat ]

				// an empty seat of the team. A team holds no more players than it has seats.
				if ( seat >= standing.players.len() )
				{
					foreach ( elem in elemTable )
						elem.Hide()

					elemTable.background.SetImage( isMyTeam ? SCOREBOARD_MATERIAL_FRIENDLY_SLOT : SCOREBOARD_MATERIAL_ENEMY_SLOT )
					elemTable.background.Show()
					continue
				}

				local player = standing.players[seat]

				if ( seat % 2 == 0 )
					elemTable.background.SetImage( isMyTeam ? SCOREBOARD_MATERIAL_FRIENDLY_PLAYER_EVEN : SCOREBOARD_MATERIAL_ENEMY_PLAYER_EVEN )
				else
					elemTable.background.SetImage( isMyTeam ? SCOREBOARD_MATERIAL_FRIENDLY_PLAYER_ODD : SCOREBOARD_MATERIAL_ENEMY_PLAYER_ODD )

				if ( player == file.selectedPlayer )
				{
					elemTable.selection.Show()
					selectedPlayerIndex = allPlayers.len()
				}
				else
				{
					elemTable.selection.Hide()
				}

				allPlayers.append( player )

				elemTable.background.Show()

				UpdateScoreboardPlayerRow( elemTable, player, localPlayer, localPlayerPlayingRanked, nameMeasureElem, highlightColor )
			}
		}

		if ( allPlayers.len() )
		{
			file.prevPlayer = allPlayers[ (selectedPlayerIndex + allPlayers.len() - 1) % allPlayers.len() ]
			file.nextPlayer = allPlayers[ (selectedPlayerIndex + 1) % allPlayers.len() ]
		}
		else
		{
			file.prevPlayer = file.selectedPlayer
			file.nextPlayer = file.selectedPlayer
		}

		UpdateScoreboardFooterButtons()

		wait 0
	}
}

function HideScoreboard()
{
	if ( !file.showingScoreboard )
		return

	file.showingScoreboard = false

	SetScoreboardPlayer( null )

	file.scoreboard.Hide()

	local localPlayer = GetLocalClientPlayer()
	local myTeam = localPlayer.GetTeam()
	local enemyTeam = GetEnemyTeam( myTeam )

	UpdateClientHudVisibility( localPlayer )

	Signal( file, "OnHideScoreboard" )

	UpdateMainHudVisibility( localPlayer, 0.0 )
	ShowScriptHUD( localPlayer )
	ClearCrosshairPriority( crosshairPriorityLevel.MENU )
	ColorCorrection_SetExclusive( file.menuColorCorrection, false )
	ColorCorrection_SetWeight( file.menuColorCorrection, 0.0 )
}

function GameStateChanged()
{
	switch ( GetGameState() )
	{
		case eGameState.Postmatch:
			delaythread( 1.5 ) ShowScoreboard()
			break
	}
}

function updatePing( player )
{
	return player.GetPing()
}

function updateVictory( player )
{
	local scoreLimit = GetScoreLimit_FromPlaylist().tofloat()
	if ( !scoreLimit )
		return UpdateAssault( player )

	local scoreFrac = player.GetAssaultScore() / scoreLimit
	return floor( scoreFrac * 100.0 )
}

function GetConnectionImage( ping )
{
	local image

	if ( ping > 150 )
		image = SCOREBOARD_MATERIAL_CONNECTION_QUALITY_1
	else if ( ping > 100 )
		image = SCOREBOARD_MATERIAL_CONNECTION_QUALITY_2
	else if ( ping > 75 )
		image = SCOREBOARD_MATERIAL_CONNECTION_QUALITY_3
	else if ( ping > 50 )
		image = SCOREBOARD_MATERIAL_CONNECTION_QUALITY_4
	else
		image = SCOREBOARD_MATERIAL_CONNECTION_QUALITY_5

	return image
}

function ClientCodeCallback_ScoreboardSelectionInput( down )
{
	if ( down )
		file.selectedPlayer = file.nextPlayer
	else
		file.selectedPlayer = file.prevPlayer

	Assert( file.showingScoreboard )
	SetScoreboardPlayer( file.selectedPlayer )
}

function GetPlayerGenIcon( player )
{
	switch ( player.GetGen() )
	{
		case 0:
			return SCOREBOARD_MATERIAL_GEN1
		case 1:
			return SCOREBOARD_MATERIAL_GEN2
		case 2:
			return SCOREBOARD_MATERIAL_GEN3
		case 3:
			return SCOREBOARD_MATERIAL_GEN4
		case 4:
			return SCOREBOARD_MATERIAL_GEN5
		case 5:
			return SCOREBOARD_MATERIAL_GEN6
		case 6:
			return SCOREBOARD_MATERIAL_GEN7
		case 7:
			return SCOREBOARD_MATERIAL_GEN8
		case 8:
			return SCOREBOARD_MATERIAL_GEN9
		case 9:
			return SCOREBOARD_MATERIAL_GEN10
		default:
			Assert( 0, "player.GetGen() did not return a value between 0 and 9" )
	}
}

function AddColumnsForGameMode( scoreboard )
{
	switch ( GAMETYPE )
	{
		case CAPTURE_POINT:
			// added RIGHT to LEFT
			AddColumnLabel( scoreboard, "deaths", SCOREBOARD_MATERIAL_DEATHS, "#SCOREBOARD_DEATHS", 0, false, UpdateDeaths )
			AddColumnLabel( scoreboard, "pilotKills", SCOREBOARD_MATERIAL_PILOT_KILLS, "#SCOREBOARD_PILOT_KILLS", 0, false, UpdateKills )
			AddColumnLabel( scoreboard, "defense", SCOREBOARD_MATERIAL_DEFENSE, "#SCOREBOARD_DEFENSE", 0, true, UpdateDefense )
			AddColumnLabel( scoreboard, "assault", SCOREBOARD_MATERIAL_HARDPOINT, "#SCOREBOARD_ASSAULT", 0, true, UpdateAssault )
			break

		case ATTRITION:
		case SCOREBOARD_GAMETYPE_FIRETEAM:
			// added RIGHT to LEFT
			AddColumnLabel( scoreboard, "deaths", SCOREBOARD_MATERIAL_DEATHS, "#SCOREBOARD_DEATHS", 0, false, UpdateDeaths )
			AddColumnLabel( scoreboard, "npcKills", SCOREBOARD_MATERIAL_NPC_KILLS, "#SCOREBOARD_GRUNT_KILLS", 0, false, UpdateNPCKills )
			AddColumnLabel( scoreboard, "titanKills", SCOREBOARD_MATERIAL_TITAN_KILLS, "#SCOREBOARD_TITAN_KILLS", 0, false, UpdateTitanKills )
			AddColumnLabel( scoreboard, "pilotKills", SCOREBOARD_MATERIAL_PILOT_KILLS, "#SCOREBOARD_PILOT_KILLS", 0, false, UpdateKills )
			AddColumnLabel( scoreboard, "victory", SCOREBOARD_MATERIAL_VICTORY_CONTRIBUTION, "#SCOREBOARD_AT_POINTS", 0, true, UpdateAssault )
			break

		case COOPERATIVE:
			// added RIGHT to LEFT
			AddColumnLabel( scoreboard, "deaths", SCOREBOARD_MATERIAL_DEATHS, "#SCOREBOARD_DEATHS", 0, false, UpdateDeaths )
			AddColumnLabel( scoreboard, "npcKills", SCOREBOARD_MATERIAL_NPC_KILLS, "#SCOREBOARD_GRUNT_KILLS", 0, false, UpdateNPCKills )
			AddColumnLabel( scoreboard, "titanKills", SCOREBOARD_MATERIAL_TITAN_KILLS, "#SCOREBOARD_TITAN_KILLS", 0, false, UpdateTitanKills )
			AddColumnLabel( scoreboard, "victory", SCOREBOARD_MATERIAL_VICTORY_CONTRIBUTION, "#SCOREBOARD_COOP_POINTS", 0, true, UpdateAssault )
			break

		case CAPTURE_THE_FLAG:
		case CAPTURE_THE_FLAG_PRO:
			// added RIGHT to LEFT
			AddColumnLabel( scoreboard, "deaths", SCOREBOARD_MATERIAL_DEATHS, "#SCOREBOARD_DEATHS", 0, false, UpdateDeaths )
			AddColumnLabel( scoreboard, "titanKills", SCOREBOARD_MATERIAL_TITAN_KILLS, "#SCOREBOARD_TITAN_KILLS", 0, false, UpdateTitanKills )
			AddColumnLabel( scoreboard, "pilotKills", SCOREBOARD_MATERIAL_PILOT_KILLS, "#SCOREBOARD_PILOT_KILLS", 0, false, UpdateKills )
			AddColumnLabel( scoreboard, "killsReturns", SCOREBOARD_MATERIAL_FLAG_RETURN, "#SCOREBOARD_RETURNS", 0, false, UpdateDefense )
			AddColumnLabel( scoreboard, "assault", SCOREBOARD_MATERIAL_FLAG_CAPTURE, "#SCOREBOARD_CAPTURES", 0, true, UpdateAssault )
			break

		case MARKED_FOR_DEATH:
		case MARKED_FOR_DEATH_PRO:
			// added RIGHT to LEFT
			AddColumnLabel( scoreboard, "deaths", SCOREBOARD_MATERIAL_DEATHS, "#SCOREBOARD_DEATHS", 0, false, UpdateDeaths )
			AddColumnLabel( scoreboard, "titanKills", SCOREBOARD_MATERIAL_TITAN_KILLS, "#SCOREBOARD_TITAN_KILLS", 0, false, UpdateTitanKills )
			AddColumnLabel( scoreboard, "pilotKills", SCOREBOARD_MATERIAL_PILOT_KILLS, "#SCOREBOARD_PILOT_KILLS", 0, false, UpdateKills )
			AddColumnLabel( scoreboard, "defense", SCOREBOARD_MATERIAL_DEFENSE, "#SCOREBOARD_MFD_MARKS_OUTLASTED", 0, false, UpdateDefense )
			AddColumnLabel( scoreboard, "assault", SCOREBOARD_MATERIAL_MARKED_FOR_DEATH_TARGET_KILLS, "#SCOREBOARD_MFD_SCORE", 0, true, UpdateAssault )
			break

		case LAST_TITAN_STANDING:
		case WINGMAN_LAST_TITAN_STANDING:
			// added RIGHT to LEFT
			AddColumnLabel( scoreboard, "assists", SCOREBOARD_MATERIAL_ASSISTS, "#SCOREBOARD_ASSISTS", 0, false, UpdateAssists )
			AddColumnLabel( scoreboard, "pilotKills", SCOREBOARD_MATERIAL_PILOT_KILLS, "#SCOREBOARD_PILOT_KILLS", 0, false, UpdateKills )
			AddColumnLabel( scoreboard, "deaths", SCOREBOARD_MATERIAL_DEATHS, "#SCOREBOARD_DEATHS", 0, false, UpdateDeaths )
			AddColumnLabel( scoreboard, "titanDamage", SCOREBOARD_MATERIAL_TITAN_DAMAGE, "#SCOREBOARD_TITAN_DAMAGE", 0, false, UpdateDefense )
			AddColumnLabel( scoreboard, "titanKills", SCOREBOARD_MATERIAL_TITAN_KILLS, "#SCOREBOARD_TITAN_KILLS", 0, true, UpdateTitanKills )
			break

		case SCAVENGER:
			// added RIGHT to LEFT
			AddColumnLabel( scoreboard, "deaths", SCOREBOARD_MATERIAL_DEATHS, "#SCOREBOARD_DEATHS", 0, false, UpdateDeaths )
			AddColumnLabel( scoreboard, "titanKills", SCOREBOARD_MATERIAL_TITAN_KILLS, "#SCOREBOARD_TITAN_KILLS", 0, false, UpdateTitanKills )
			AddColumnLabel( scoreboard, "pilotKills", SCOREBOARD_MATERIAL_PILOT_KILLS, "#SCOREBOARD_PILOT_KILLS", 0, false, UpdateKills )
			AddColumnLabel( scoreboard, "assault", SCOREBOARD_MATERIAL_FLAG_CAPTURE, "#SCOREBOARD_SCORE", 0, true, UpdateAssault )
			break

		case BIG_BROTHER:
			// added RIGHT to LEFT
			AddColumnLabel( scoreboard, "deaths", SCOREBOARD_MATERIAL_DEATHS, "#SCOREBOARD_DEATHS", 0, false, UpdateDeaths )
			AddColumnLabel( scoreboard, "titanKills", SCOREBOARD_MATERIAL_TITAN_KILLS, "#SCOREBOARD_TITAN_KILLS", 0, false, UpdateTitanKills )
			AddColumnLabel( scoreboard, "pilotKills", SCOREBOARD_MATERIAL_PILOT_KILLS, "#SCOREBOARD_PILOT_KILLS", 0, true, UpdateKills )
			AddColumnLabel( scoreboard, "defense", SCOREBOARD_MATERIAL_BOMB_DEFUSED, "#SCOREBOARD_BOMBS_DEFUSED", 0, true, UpdateDefense )
			AddColumnLabel( scoreboard, "assault", SCOREBOARD_MATERIAL_BOMB_PLANTED, "#SCOREBOARD_BOMBS_PLANTED", 0, true, UpdateAssault )
			break

		case PILOT_SKIRMISH:
		case LIVE_FIRE:
			AddColumnLabel( scoreboard, "assists", SCOREBOARD_MATERIAL_ASSISTS, "#SCOREBOARD_ASSISTS", 0, false, UpdateAssists )
			AddColumnLabel( scoreboard, "deaths", SCOREBOARD_MATERIAL_DEATHS, "#SCOREBOARD_DEATHS", 0, true, UpdateDeaths )
			AddColumnLabel( scoreboard, "pilotKills", SCOREBOARD_MATERIAL_PILOT_KILLS, "#SCOREBOARD_PILOT_KILLS", 0, true, UpdateKills )
			break

		case TITAN_BRAWL:
		case TITAN_BRAWL_AUTO:
		case TURBO_TITAN_BRAWL:
		case TURBO_TITAN_FFA:
		case TITAN_FFA:
			AddColumnLabel( scoreboard, "assists", SCOREBOARD_MATERIAL_ASSISTS, "#SCOREBOARD_ASSISTS", 0, false, UpdateAssists )
			AddColumnLabel( scoreboard, "deaths", SCOREBOARD_MATERIAL_DEATHS, "#SCOREBOARD_DEATHS", 0, true, UpdateDeaths )
			AddColumnLabel( scoreboard, "titanDamage", SCOREBOARD_MATERIAL_TITAN_DAMAGE, "#SCOREBOARD_TITAN_DAMAGE", 0, false, UpdateDefense )
			AddColumnLabel( scoreboard, "titanKills", SCOREBOARD_MATERIAL_TITAN_KILLS, "#SCOREBOARD_TITAN_KILLS", 0, true, UpdateTitanKills )
			break

		case TITAN_MFD:
		case TITAN_MFD_PRO:
			// added RIGHT to LEFT
			AddColumnLabel( scoreboard, "assists", SCOREBOARD_MATERIAL_ASSISTS, "#SCOREBOARD_ASSISTS", 0, false, UpdateAssists )
			AddColumnLabel( scoreboard, "deaths", SCOREBOARD_MATERIAL_DEATHS, "#SCOREBOARD_DEATHS", 0, false, UpdateDeaths )
			AddColumnLabel( scoreboard, "titanKills", SCOREBOARD_MATERIAL_TITAN_KILLS, "#SCOREBOARD_TITAN_KILLS", 0, false, UpdateTitanKills )
			AddColumnLabel( scoreboard, "defense", SCOREBOARD_MATERIAL_DEFENSE, "#SCOREBOARD_MFD_MARKS_OUTLASTED", 0, false, UpdateDefense )
			AddColumnLabel( scoreboard, "assault", SCOREBOARD_MATERIAL_MARKED_FOR_DEATH_TARGET_KILLS, "#SCOREBOARD_MFD_SCORE", 0, true, UpdateAssault )
			break

		case GUN_GAME:
			// added RIGHT to LEFT
			AddColumnLabel( scoreboard, "assists", SCOREBOARD_MATERIAL_ASSISTS, "#SCOREBOARD_ASSISTS", 0, false, UpdateAssists )
			AddColumnLabel( scoreboard, "deaths", SCOREBOARD_MATERIAL_DEATHS, "#SCOREBOARD_DEATHS", 0, false, UpdateDeaths )
			AddColumnLabel( scoreboard, "pilotKills", SCOREBOARD_MATERIAL_PILOT_KILLS, "#SCOREBOARD_PILOT_KILLS", 0, true, UpdateKills )
			AddColumnLabel( scoreboard, "assault", SCOREBOARD_MATERIAL_MARKED_FOR_DEATH_TARGET_KILLS, "#SCOREBOARD_SCORE", 0, true, UpdateAssault )
			break

		default:
			// added RIGHT to LEFT
			AddColumnLabel( scoreboard, "assists", SCOREBOARD_MATERIAL_ASSISTS, "#SCOREBOARD_ASSISTS", 0, false, UpdateAssists )
			AddColumnLabel( scoreboard, "titanKills", SCOREBOARD_MATERIAL_TITAN_KILLS, "#SCOREBOARD_TITAN_KILLS", 0, false, UpdateTitanKills )
			AddColumnLabel( scoreboard, "deaths", SCOREBOARD_MATERIAL_DEATHS, "#SCOREBOARD_DEATHS", 0, true, UpdateDeaths )
			AddColumnLabel( scoreboard, "pilotKills", SCOREBOARD_MATERIAL_PILOT_KILLS, "#SCOREBOARD_PILOT_KILLS", 0, true, UpdateKills )
			break
	}
}

// The wave block (wave number/name, remaining enemies, enemy type boxes) is pinned under a player row in hudscoreboard.res: under row 3 (the 4th)
// for the 4 rows of vanilla Frontier Defense, which is on top of the player rows as soon as the board has more. The res has one copy of the block
// per row 4 - 8 ("..._R<n>", pinned under row n): the copy under the last listed row is used, the others stay hidden. The compact board (more
// than SCOREBOARD_STOCK_MAX_TEAM_ROWS rows) uses the "_C" copy right of its rows (InitCoopCompactLayout).
function InitCoopScoreboard( scoreboard, numRows )
{
	file.CoopWaveNumber				<- null
	file.CoopWaveName				<- null
	file.CoopWaveRemainingEnemies	<- null
	file.CoopWaveEnemyTypeArray		<- []
	file.CoopWaveContinuesRemaining	<- null
	file.CoopWaveContinuesCount		<- null
	file.CoopStars					<- {}
	file.CoopStars[0]				<- null
	file.CoopStars[1]				<- null
	file.CoopStars[2]				<- null

	// hudscoreboard.res has stock rows 0 - 8 (and wave block copies for the last row 4 - 8, and for the compact rows)
	local waveSuffix = ""
	if ( file.compact )
		waveSuffix = "_C"
	else if ( numRows > 4 )
		waveSuffix = "_R" + ( numRows - 1 )

	if ( waveSuffix != "" )
	{
		// the block under row 3 is not used: keep its elements hidden
		HudElement( "ScoreboardTD_WaveNumber", scoreboard ).Hide()
		HudElement( "ScoreboardTD_WaveName", scoreboard ).Hide()
		HudElement( "ScoreboardTD_RemainingEnemies", scoreboard ).Hide()
		for ( local i = 0; i < 10; i++ )
			HudElement( "ScoreboardTD_WaveEnemyType_" + i, scoreboard ).Hide()
	}

	file.CoopWaveNumber				= HudElement( "ScoreboardTD_WaveNumber" + waveSuffix, scoreboard )
	file.CoopWaveName				= HudElement( "ScoreboardTD_WaveName" + waveSuffix, scoreboard )
	file.CoopWaveRemainingEnemies	= HudElement( "ScoreboardTD_RemainingEnemies" + waveSuffix, scoreboard )
	file.CoopWaveContinuesRemaining	= HudElement( "ScoreboardTD_ContinuesRemaining_Title", scoreboard )
	file.CoopWaveContinuesCount		= HudElement( "ScoreboardTD_ContinuesRemaining_Count", scoreboard )
	file.CoopStars[0]				= HudElement( "ScoreboardTD_Star_0", scoreboard )
	file.CoopStars[1]				= HudElement( "ScoreboardTD_Star_1", scoreboard )
	file.CoopStars[2]				= HudElement( "ScoreboardTD_Star_2", scoreboard )

	file.CoopWaveNumber.Hide()
	file.CoopWaveName.Hide()
	file.CoopWaveRemainingEnemies.Hide()
	file.CoopWaveContinuesRemaining.Hide()
	file.CoopWaveContinuesCount.Hide()
	file.CoopStars[0].Show()
	file.CoopStars[1].Show()
	file.CoopStars[2].Show()

	InitWaveEnemyTypes( scoreboard, waveSuffix )
}

function InitWaveEnemyTypes( scoreboard, waveSuffix )
{
	for ( local i = 0; i < 10; i++ )
	{
		local elem = HudElement( "ScoreboardTD_WaveEnemyType_" + i + waveSuffix, scoreboard )
		elem.s.bg <- elem.GetChild( "WaveEnemyType_info_box" )
		elem.s.count <- elem.GetChild( "WaveEnemyType_Count" )
		elem.s.image <- elem.GetChild( "WaveEnemyType_Image" )
		elem.s.name <- elem.GetChild( "WaveEnemyType_Name" )

		HideWaveEnemyTypeElem( elem )

		file.CoopWaveEnemyTypeArray.append( elem )
	}
}

function UpdateWaveEnemyTypes()
{
	local scoreboard = file.scoreboard

	local TD_numTitans 			= level.nv.TD_numTitans
	local TD_numNukeTitans 		= level.nv.TD_numNukeTitans
	local TD_numMortarTitans	= level.nv.TD_numMortarTitans
	local TD_numEMPTitans 		= level.nv.TD_numEMPTitans
	local TD_numSuicides 		= level.nv.TD_numSuicides
	local TD_numSnipers 		= level.nv.TD_numSnipers
	local TD_numSpectres 		= level.nv.TD_numSpectres
	local TD_numGrunts 			= level.nv.TD_numGrunts
	local TD_numCloakedDrone 	= level.nv.TD_numCloakedDrone
	local totalEnemyNum 		= GetTotalEnemyNum()

	HideAllWaveEnemyTypeElems()

	//the order here desides the display order
	local iconIndex = 0
	if ( TD_numEMPTitans >= 0 )
	{
		SetWaveEnemyTypeIcon( iconIndex, SCOREBOARD_MATERIAL_COOP_EMP_TITAN, TD_numEMPTitans, eCoopAIType.empTitan )
		iconIndex++
	}
	if ( TD_numNukeTitans >= 0 )
	{
		SetWaveEnemyTypeIcon( iconIndex, SCOREBOARD_MATERIAL_COOP_NUKE_TITAN, TD_numNukeTitans, eCoopAIType.nukeTitan )
		iconIndex++
	}
	if ( TD_numMortarTitans >= 0 )
	{
		SetWaveEnemyTypeIcon( iconIndex, SCOREBOARD_MATERIAL_COOP_MORTAR_TITAN, TD_numMortarTitans, eCoopAIType.mortarTitan )
		iconIndex++
	}
	if ( TD_numTitans >= 0 )
	{
		SetWaveEnemyTypeIcon( iconIndex, SCOREBOARD_MATERIAL_COOP_TITAN, TD_numTitans, eCoopAIType.titan )
		iconIndex++
	}
	if ( TD_numCloakedDrone >= 0 )
	{
		SetWaveEnemyTypeIcon( iconIndex, SCOREBOARD_MATERIAL_COOP_CLOAK_DRONE, TD_numCloakedDrone, eCoopAIType.cloakedDrone )
		iconIndex++
	}
	if ( TD_numSuicides >= 0 )
	{
		SetWaveEnemyTypeIcon( iconIndex, SCOREBOARD_MATERIAL_COOP_SUICIDE_SPECTRE, TD_numSuicides, eCoopAIType.suicideSpectre )
		iconIndex++
	}
	if ( TD_numSnipers >= 0 )
	{
		SetWaveEnemyTypeIcon( iconIndex, SCOREBOARD_MATERIAL_COOP_SNIPER_SPECTRE, TD_numSnipers, eCoopAIType.sniperSpectre )
		iconIndex++
	}
	if ( TD_numSpectres >= 0 )
	{
		SetWaveEnemyTypeIcon( iconIndex, SCOREBOARD_MATERIAL_COOP_SPECTRE, TD_numSpectres, eCoopAIType.spectre )
		iconIndex++
	}
	if ( TD_numGrunts >= 0 )
	{
		SetWaveEnemyTypeIcon( iconIndex, SCOREBOARD_MATERIAL_COOP_GRUNT, TD_numGrunts, eCoopAIType.grunt )
		iconIndex++
	}
}

function SetWaveEnemyTypeIcon( index, image, num, aiTypeIdx )
{
	local elem = file.CoopWaveEnemyTypeArray[ index ]
	elem.Show()

	elem.s.bg.Show()

	elem.s.image.SetImage( image )
	elem.s.image.Show()

	elem.s.count.SetText( num.tostring() )
	elem.s.count.Show()

	local aiTypeInfo = level.enemyAnnounceCardInfos[ aiTypeIdx ]
	local name = aiTypeInfo.title

	elem.s.name.SetText( name )
	elem.s.name.Show()
}

function HideWaveEnemyTypeElem( elem )
{
	elem.Hide()
	elem.s.bg.Hide()
	elem.s.count.Hide()
	elem.s.image.Hide()
	elem.s.name.Hide()
}

function HideAllWaveEnemyTypeElems()
{
	foreach( elem in file.CoopWaveEnemyTypeArray )
	{
		HideWaveEnemyTypeElem( elem )
	}
}

function SetFullScoreboardStar( starIndex )
{
	file.CoopStars[starIndex].SetImage( SCOREBOARD_MATERIAL_COOP_STARS )
}
Globalize( SetFullScoreboardStar )


function SetEmptyScoreboardStar( starIndex )
{
	file.CoopStars[starIndex].SetImage( SCOREBOARD_MATERIAL_COOP_STARS_EMPTY )
}
Globalize( SetEmptyScoreboardStar )

function TitanBrawlAuto_IsScoreboardEnabled()
{
	return GAMETYPE == TITAN_BRAWL_AUTO
}

function TitanBrawlAuto_IsRosterEntry( entry )
{
	return entry != null && typeof entry == "table" && ( "isAutoTitan" in entry ) && entry.isAutoTitan
}

function TitanBrawlAuto_GetRosterEncoded( team )
{
	if ( team == TEAM_IMC )
		return ( "autoTitanRosterIMC" in level.nv ) ? level.nv.autoTitanRosterIMC : ""
	if ( team == TEAM_MILITIA )
		return ( "autoTitanRosterMilitia" in level.nv ) ? level.nv.autoTitanRosterMilitia : ""
	return ""
}

function TitanBrawlAuto_GetRosterForDisplay( team )
{
	if ( !TitanBrawlAuto_IsScoreboardEnabled() )
		return []

	local encoded = TitanBrawlAuto_GetRosterEncoded( team )
	if ( encoded == null )
		encoded = ""

	if ( !( team in file.autoTitanRosterEncoded ) || file.autoTitanRosterEncoded[team] != encoded )
	{
		file.autoTitanRosterEncoded[team] <- encoded
		file.autoTitanRoster[team] <- TitanBrawlAuto_DecodeRoster( encoded, team )
	}

	return file.autoTitanRoster[team]
}

function TitanBrawlAuto_DecodeRoster( encoded, team )
{
	local result = []
	if ( encoded == null || encoded == "" )
		return result

	local entries = TitanBrawlAuto_Split( encoded, ";" )
	foreach ( entryStr in entries )
	{
		if ( entryStr == "" )
			continue

		local fields = TitanBrawlAuto_Split( entryStr, "," )
		if ( fields.len() < 7 )
			continue

		local entry =
		{
			isAutoTitan = true,
			team = team,
			guid = TitanBrawlAuto_ParseInt( fields[0] ),
			name = fields[1],
			kills = TitanBrawlAuto_ParseInt( fields[2] ),
			deaths = TitanBrawlAuto_ParseInt( fields[3] ),
			titanKills = TitanBrawlAuto_ParseInt( fields[4] ),
			assists = TitanBrawlAuto_ParseInt( fields[5] ),
			alive = TitanBrawlAuto_ParseInt( fields[6] ) != 0
		}

		result.append( entry )
	}

	return result
}

function TitanBrawlAuto_ParseInt( value )
{
	if ( value == null || value == "" )
		return 0
	return value.tointeger()
}

function TitanBrawlAuto_Split( input, delimiter )
{
	local result = []
	local start = 0
	local delimLen = delimiter.len()

	while ( true )
	{
		local pos = input.find( delimiter, start )
		if ( pos == null )
		{
			result.append( input.slice( start ) )
			break
		}

		result.append( input.slice( start, pos ) )
		start = pos + delimLen
	}

	return result
}

function TitanBrawlAuto_GetColumnValue( entry, column )
{
	switch ( column )
	{
		case "assists":
			return entry.assists
		case "deaths":
			return entry.deaths
		case "titanKills":
			return entry.titanKills
		case "pilotKills":
			return entry.kills
	}

	return 0
}

function TitanBrawlAuto_FillScoreboardRow( elemTable, entry, team, data_highlight_bg_color, nameMeasureElem )
{
	elemTable.selection.Hide()
	elemTable.playerNumber.Hide()
	elemTable.leader.Hide()
	elemTable.lvl.Hide()
	elemTable.artImage.Hide()
	elemTable.mic.Hide()

	elemTable.status.SetImage( entry.alive ? SCOREBOARD_MATERIAL_STATUS_TITAN : SCOREBOARD_MATERIAL_STATUS_DEAD )
	elemTable.status.Show()

	elemTable.name.SetText( entry.name )
	elemTable.name.SetColor( [230, 230, 230, 255] )
	elemTable.name.SetWidth( GetScoreboardNameWidth( nameMeasureElem ) )
	elemTable.name.Show()

	elemTable.connection.SetText( "--" )
	elemTable.connection.Show()

	foreach ( varName, hudElem in file.columnLabels )
	{
		if ( !( varName in elemTable ) )
			continue

		local value = TitanBrawlAuto_GetColumnValue( entry, varName )
		elemTable[varName].SetText( file.columnLabelsLocalize[ varName ], value, "" )

		if ( file.highlightColumns[varName] )
		{
			elemTable[varName].SetColor( file.data_highlight_color )
			elemTable[varName].SetColorBG( data_highlight_bg_color[team] )
		}
		else
		{
			elemTable[varName].SetColor( file.data_default_color )
			elemTable[varName].SetColorBG( [0,0,0,0] )
		}

		elemTable[varName].Show()
	}
}

function InitCompactLayout( scoreboard, numTeamPlayers, myTeam )
{
	local resMultiplier = level.screenSize[1] / 480.0
	local scoreWidth = file.teamElems[myTeam].score.GetWidth()
	local teamGap = (SCOREBOARD_COMPACT_TEAM_GAP * resMultiplier).tointeger()
	local rightPad = (5 * resMultiplier).tointeger()
	local screenMargin = (8 * resMultiplier).tointeger()
	local rowWidth
	if ( GAMETYPE == COOPERATIVE )
	{
		rowWidth = InitCoopCompactLayout( scoreboard, myTeam, numTeamPlayers, scoreWidth, screenMargin )
	}
	else
	{
		local maxRowWidth = ((level.screenSize[0] - 2 * screenMargin - teamGap - rightPad) / 2 - scoreWidth).tointeger()
		rowWidth = min( (SCOREBOARD_COMPACT_ROW_WIDTH * resMultiplier).tointeger(), maxRowWidth )
	}

	// Winning team block at the header's left edge, losing team block right of it (offset used by ShowScoreboard).
	file.compactTeamOffset <- scoreWidth + rowWidth + teamGap

	foreach ( team, rows in file.playerElems )
	{
		foreach ( row in rows )
		{
			row.background.SetWidth( rowWidth )
			row.selection.SetWidth( rowWidth )
		}
	}

	local rowHeight = (SCOREBOARD_PLAYER_HEIGHT_COMPACT * resMultiplier).tointeger()
	local separatorHeight = (SCOREBOARD_PLAYER_SEPARATOR_HEIGHT * resMultiplier).tointeger()
	local width = 2 * (scoreWidth + rowWidth) + teamGap + rightPad
	local height = file.header.background.GetHeight() + (rowHeight + separatorHeight) * numTeamPlayers - separatorHeight + (6 * resMultiplier).tointeger()
	if ( GAMETYPE == COOPERATIVE )
		width = file.coopCompact.width	// the height follows the content: UpdateCoopCompactLayout
	file.background.SetWidth( width )
	file.background.SetHeight( height )
	file.background.SetY( 0 )
	file.header.background.SetWidth( width )

	// The stock column header and column lines only line up with the stacked layout.
	HudElement( "ConnectionColumnLabel", scoreboard ).Hide()
	HudElement( "ConnectionColumnIconBackground", scoreboard ).Hide()
	HudElement( "ConnectionColumnIcon", scoreboard ).Hide()
	foreach ( elem in file.columnIconBackgrounds )
		elem.Hide()
	foreach ( elem in file.columnIcons )
		elem.Hide()
	foreach ( elem in file.columnLabels )
		elem.Hide()
	foreach ( elem in file.columnLines )
		elem.Hide()

	foreach ( teamName, team in file.compactTeams )
		file.compactHeaderIcons.append( { icon = HudElement( "ScoreboardCompact" + teamName + "ConnectionIcon", scoreboard ), team = team, resIndex = -1 } )
	foreach ( entry in file.compactHeaderIcons )
		entry.icon.Show()

	// Names run from their xpos up to the leftmost data column (fixed per layout, independent of team side).
	local columnWidth = (SCOREBOARD_COMPACT_COLUMN_WIDTH * resMultiplier).tointeger()
	local nameEnd = rowWidth - ((SCOREBOARD_COMPACT_CONNECTION_WIDTH + 1) * resMultiplier).tointeger() - columnWidth * file.numScoreColums
	file.compactNameWidth <- max( 0, nameEnd - (SCOREBOARD_COMPACT_NAME_X * resMultiplier).tointeger() )
}

// Co-op compact board: the row width, and file.coopCompact for UpdateCoopCompactLayout. The player numbers move to a column left of
// the rows (in the compact rows they are pinned at the row's left edge, under the mic). The enemy cards go in a grid of as many columns
// as fit, at least SCOREBOARD_COOP_CARD_COLUMNS_WANTED if narrowing the rows (not under SCOREBOARD_COOP_MIN_ROW_WIDTH) makes room for
// them; cards 1 - 9 are pinned to card 0's top left corner.
function InitCoopCompactLayout( scoreboard, myTeam, numTeamPlayers, scoreWidth, screenMargin )
{
	local resMultiplier = level.screenSize[1] / 480.0
	local cards = file.CoopWaveEnemyTypeArray
	local cardWidth = cards[0].GetWidth()
	local cardHeight = cards[0].GetHeight()
	local cardGap = (SCOREBOARD_COOP_CARD_GAP * resMultiplier).tointeger()
	local cardRowGap = (SCOREBOARD_COOP_CARD_ROW_GAP * resMultiplier).tointeger()
	local numberColumn = (SCOREBOARD_COOP_NUMBER_COLUMN * resMultiplier).tointeger()
	local panelGap = (SCOREBOARD_COOP_PANEL_GAP * resMultiplier).tointeger()
	local inset = (SCOREBOARD_COOP_PANEL_INSET * resMultiplier).tointeger()
	local wavePad = (SCOREBOARD_COOP_WAVE_PAD * resMultiplier).tointeger()

	// screen width left for the rows and the cards
	local room = level.screenSize[0] - 2 * screenMargin - scoreWidth - numberColumn - panelGap - 2 * wavePad - inset
	local rowWidth = min( (SCOREBOARD_COMPACT_ROW_WIDTH * resMultiplier).tointeger(), room )
	local columns = (room - rowWidth + cardGap) / (cardWidth + cardGap)
	if ( columns < SCOREBOARD_COOP_CARD_COLUMNS_WANTED )
	{
		local wantedWidth = SCOREBOARD_COOP_CARD_COLUMNS_WANTED * (cardWidth + cardGap) - cardGap
		rowWidth = max( (SCOREBOARD_COOP_MIN_ROW_WIDTH * resMultiplier).tointeger(), min( rowWidth, room - wantedWidth ) )
		columns = (room - rowWidth + cardGap) / (cardWidth + cardGap)
	}
	columns = max( 1, min( columns, SCOREBOARD_COOP_MAX_CARD_COLUMNS ) )

	for ( local i = 1; i < cards.len(); i++ )
		cards[i].SetPos( -(i % columns) * (cardWidth + cardGap), -(i / columns) * (cardHeight + cardRowGap) )

	// offsets from a pinned corner point away from the sibling: the first row moves right, the numbers left of their rows
	local rows = file.playerElems[myTeam]
	rows[0].background.SetPos( numberColumn, 0 )
	foreach ( row in rows )
		row.playerNumber.SetPos( numberColumn, 0 )

	local cardsWidth = columns * cardWidth + (columns - 1) * cardGap
	local wavePanelWidth = wavePad + cardsWidth + wavePad
	local layout = {
		columns = columns,
		cardHeight = cardHeight,
		cardRowGap = cardRowGap,
		width = scoreWidth + numberColumn + rowWidth + panelGap + wavePanelWidth + inset,
		panelTop = (SCOREBOARD_COOP_PANEL_TOP * resMultiplier).tointeger(),
		inset = inset,
		bottomPad = (SCOREBOARD_COOP_BOTTOM_PAD * resMultiplier).tointeger(),
		firstRow = rows[0].background,
		lastRow = rows[numTeamPlayers - 1].background,
		playersPanel = HudElement( "ScoreboardCoopPlayersPanel_C", scoreboard ),
		wavePanel = HudElement( "ScoreboardCoopWavePanel_C", scoreboard ),
		waveLine = HudElement( "ScoreboardCoopWaveLine_C", scoreboard ),
		borders = [],
		bordersAcross = []	// top and bottom
	}
	layout.playersPanel.SetWidth( numberColumn + rowWidth )
	layout.wavePanel.SetWidth( wavePanelWidth )
	layout.waveLine.SetWidth( wavePanelWidth )
	foreach ( side in [ "Left", "Right" ] )
		layout.borders.append( HudElement( "ScoreboardCoopBorder" + side + "_C", scoreboard ) )
	foreach ( side in [ "Top", "Bottom" ] )
		layout.bordersAcross.append( HudElement( "ScoreboardCoopBorder" + side + "_C", scoreboard ) )
	foreach ( elem in layout.bordersAcross )
		elem.SetWidth( layout.width )

	file.coopCompact <- layout
	return rowWidth
}

// Each frame: the background (and its panels) down to the lowest of the rows, the left column (retries remaining) and the wave
// block's last row of cards shown. The background is centred on the screen, so its top moves with its height: the bottoms are
// measured from it.
function UpdateCoopCompactLayout()
{
	local layout = file.coopCompact

	local shown = 0
	foreach ( elem in file.CoopWaveEnemyTypeArray )
	{
		if ( elem.IsVisible() )
			shown++
	}
	local waveBottom = file.CoopWaveRemainingEnemies.GetAbsY() + file.CoopWaveRemainingEnemies.GetHeight()
	if ( shown > 0 )
	{
		local cardRows = (shown + layout.columns - 1) / layout.columns
		local firstCard = file.CoopWaveEnemyTypeArray[0]
		waveBottom = firstCard.GetAbsY() + cardRows * (layout.cardHeight + layout.cardRowGap) - layout.cardRowGap
	}

	local top = file.background.GetAbsY()
	local bottom = layout.lastRow.GetAbsY() + layout.lastRow.GetHeight()
	bottom = max( bottom, file.CoopWaveContinuesCount.GetAbsY() + file.CoopWaveContinuesCount.GetHeight() )
	bottom = max( bottom, waveBottom )
	local height = bottom + layout.bottomPad + layout.inset - top
	file.background.SetHeight( height )
	foreach ( elem in layout.borders )
		elem.SetHeight( height )

	local panelHeight = height - layout.inset - (layout.firstRow.GetAbsY() - layout.panelTop - top)
	layout.playersPanel.SetHeight( panelHeight )
	layout.wavePanel.SetHeight( panelHeight )

	foreach ( elem in [ layout.playersPanel, layout.wavePanel, layout.waveLine ] )
		elem.Show()
	foreach ( elem in layout.borders )
		elem.Show()
	foreach ( elem in layout.bordersAcross )
		elem.Show()
}

// The compact Status and Art panels and the compact header icons are placed here from the row backgrounds instead
// of being pinned in hudscoreboard.res: pinned there they kept the position of their first layout (docs/PLAYERS64.md,
// section 5). SetPos is relative to the panels' parent, the scoreboard.
function PlaceCompactRowIcons( elemTable )
{
	local resMultiplier = level.screenSize[1] / 480.0
	local panel = elemTable.status.GetParent()	// "parent" is a keyword in this Squirrel
	local x = elemTable.background.GetAbsX() - panel.GetAbsX()
	local y = elemTable.background.GetAbsY() - panel.GetAbsY()
	elemTable.status.SetPos( x + (SCOREBOARD_COMPACT_STATUS_X * resMultiplier).tointeger(), y )
	elemTable.artImage.SetPos( x + (SCOREBOARD_COMPACT_ART_X * resMultiplier).tointeger(), y )
}

// Each header icon sits centred above its column of the team's first row, 1 unit higher. Columns are counted from
// the row's right edge as in hudscoreboard.res: Connection, then Column6, Column5, ... (SCOREBOARD_COMPACT_COLUMN_WIDTH each).
function PlaceCompactHeaderIcons()
{
	local resMultiplier = level.screenSize[1] / 480.0
	foreach ( entry in file.compactHeaderIcons )
	{
		local background = file.playerElems[entry.team][0].background
		local panel = entry.icon.GetParent()
		local rightUnits = 0
		local widthUnits = SCOREBOARD_COMPACT_CONNECTION_WIDTH
		if ( entry.resIndex >= 0 )
		{
			rightUnits = SCOREBOARD_COMPACT_CONNECTION_WIDTH + 1 + (MAX_SCORE_COLUMNS - 1 - entry.resIndex) * SCOREBOARD_COMPACT_COLUMN_WIDTH
			widthUnits = SCOREBOARD_COMPACT_COLUMN_WIDTH
		}
		local right = background.GetAbsX() + background.GetWidth() - (rightUnits * resMultiplier).tointeger()
		local width = (widthUnits * resMultiplier).tointeger()
		local x = right - width + (width - entry.icon.GetWidth()) / 2 - panel.GetAbsX()
		local y = background.GetAbsY() - entry.icon.GetHeight() - (1 * resMultiplier).tointeger() - panel.GetAbsY()
		entry.icon.SetPos( x, y )
	}
}

function GetScoreboardNameWidth( nameMeasureElem )
{
	if ( file.compact )
		return file.compactNameWidth

	return file.nameEndColumn.GetAbsX() - nameMeasureElem.GetAbsX()
}

function Scoreboard_IsMultiTeamMode()
{
	return ( "IsMultiTeamMode" in getroottable() ) && IsMultiTeamMode()
}

function GetNumTeamPlayers()
{
	if ( Scoreboard_IsMultiTeamMode() )
		return GetScoreboardGroupRowsPerBlock()

	local numTeamPlayers
	if ( GAMETYPE == COOPERATIVE )
		numTeamPlayers = max( 4, GetCurrentPlaylistVar( "max players", 4 ).tointeger() )
	else
		numTeamPlayers = max( 6, GetCurrentPlaylistVar( "max players", 12 ).tointeger() / 2.0 )

	// hudscoreboard.res has SCOREBOARD_COMPACT_MAX_TEAM_ROWS row groups per team.
	return min( numTeamPlayers, SCOREBOARD_COMPACT_MAX_TEAM_ROWS )
}

function InitColumnLines( scoreboard )
{
	file.columnLines <- []
	file.columnLines.append( HudElement( "ScoreboardMyTeamColumnLineMic", scoreboard ) )
	file.columnLines.append( HudElement( "ScoreboardMyTeamColumnLineStatus", scoreboard ) )
	file.columnLines.append( HudElement( "ScoreboardMyTeamColumnLineLvl", scoreboard ) )
	file.columnLines.append( HudElement( "ScoreboardMyTeamColumnLineConnection", scoreboard ) )
	file.columnLines.append( HudElement( "ScoreboardMyTeamColumnLinePlayerNumber", scoreboard ) )

	file.enemyColumnLines <- HudElementGroup( "enemyColumnLines" )
	local hudElement = HudElement( "ScoreboardEnemyTeamColumnLineMic", scoreboard )
	file.enemyColumnLines.AddElement( hudElement )
	file.columnLines.append( hudElement )
	local hudElement = HudElement( "ScoreboardEnemyTeamColumnLineStatus", scoreboard )
	file.enemyColumnLines.AddElement( hudElement )
	file.columnLines.append( hudElement )
	local hudElement = HudElement( "ScoreboardEnemyTeamColumnLineLvl", scoreboard )
	file.enemyColumnLines.AddElement( hudElement )
	file.columnLines.append( hudElement )
	local hudElement = HudElement( "ScoreboardEnemyTeamColumnLineConnection", scoreboard )
	file.enemyColumnLines.AddElement( hudElement )
	file.columnLines.append( hudElement )
	local hudElement = HudElement( "ScoreboardEnemyTeamColumnLinePlayerNumber", scoreboard )
	file.enemyColumnLines.AddElement( hudElement )
	file.columnLines.append( hudElement )
}

function HideCrosshairIfScoreBoardIsShowing()
{
	local player = GetLocalClientPlayer()

	if ( IsInScoreboard( player ) )
		SetCrosshairPriorityState( crosshairPriorityLevel.MENU, CROSSHAIR_STATE_HIDE_ALL )
}
