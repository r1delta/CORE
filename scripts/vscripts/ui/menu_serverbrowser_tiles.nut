const SERVER_GRID_COLUMNS = 3
const SERVER_GRID_ROWS = 3
const SERVER_GRID_TILES = 9 // SERVER_GRID_COLUMNS * SERVER_GRID_ROWS
const SERVER_GRID_PAGE_ROWS = 3 // one page = the rows visible at once

// Server preview column, in menu units (see MapInfoBackground / NextMapDesc in server_browser.menu)
const SERVER_INFO_MIN_HEIGHT = 108
const SERVER_INFO_MAX_HEIGHT = 146 // the backdrop never grows past the search row beneath it
const SERVER_INFO_DESC_OFFSET = 45 // description top relative to the backdrop top
const SERVER_INFO_PLAYLIST_SHIFT = 12 // how far the mode line and the description move down when the playlist line is shown
const SERVER_INFO_PADDING = 8 // space below the description
const SERVER_INFO_TEXT_INSET = 7 // server name left edge relative to the backdrop left edge
const SERVER_INFO_TEXT_MARGIN = 3 // space kept free to the right of the server name
const SERVER_DESC_MAX_CHARS = 240 // longer descriptions would run out of the backdrop
const SERVER_PLAYERS_MAX_CHARS = 400 // the same for the player list; the smallest font holds about this much

const SERVER_VIEW_ABOUT = 0 // what the preview box under the server name shows
const SERVER_VIEW_PLAYERS = 1
const SERVER_TILE_MODE_CHARS = 25 // the game mode on a tile has room for this many characters
const SERVER_STATUS_LINE_CHARS = 70 // the status message over the empty grid is broken into lines of at most this many characters

const SERVER_GRID_REPEAT_DELAY = 0.4 // seconds before a held stick / d-pad direction starts repeating scrolls
const SERVER_GRID_REPEAT_RATE = 0.1 // seconds between repeated scrolls

const SERVER_SORT_PLAYERS = 0
const SERVER_SORT_NAME = 1
const SERVER_SORT_MAP = 2
const SERVER_SORT_MODE = 3

function main()
{
    Globalize( InitServerBrowserTilesMenu )
    Globalize( OnOpenServerBrowserTilesMenu )
    Globalize( OnCloseServerBrowserTilesMenu )
    Globalize( RefreshServerTiles )
    Globalize( SwitchServerPreviewView )

    RegisterSignal( "OnCloseServerBrowser" )

    file.menu <- null
    file.tiles <- []
    file.playerLabels <- []
    file.modeLabels <- []
    file.serverList <- []
    file.scrollRow <- 0
    file.maxScrollRow <- 0
    file.focusSlot <- 0

    // Search/filter/sort state
    file.searchBox <- null
    file.searchTerm <- ""
    file.useSearch <- false
    file.sortMode <- SERVER_SORT_PLAYERS
    file.previewView <- SERVER_VIEW_PLAYERS
    file.previewServer <- null
    file.filterMode <- 0 // delta_ui_server_filter: 0 hide none, 1 hide empty, 2 hide full, 3 hide both

    file.refreshing <- false
    file.refreshGeneration <- 0
    file.listError <- "" // why the master server's last answer is empty, "" when it answered
    file.controllerGlyphs <- null
}

function InitServerBrowserTilesMenu( menu )
{
    file.menu = menu

    file.serverList <- []
    uiGlobal.serverList <- []
    uiGlobal.serversArrayFiltered <- []
    uiGlobal.scrollOffset <- 0

    // Buttons that got an event handler below are already created as elements; GetChild() on them throws.
    // Look them up by classname instead.
    AddEventHandlerToButtonClass( menu, "ServerButton", UIE_CLICK, Bind( OnServerButtonClicked ) )
    AddEventHandlerToButtonClass( menu, "ServerButton", UIE_GET_FOCUS, Bind( OnServerButtonFocused ) )
    AddEventHandlerToButtonClass( menu, "ServerButton", UIE_LOSE_FOCUS, Bind( OnServerButtonLostFocus ) )
    AddEventHandlerToButtonClass( menu, "ServerPageUpClass", UIE_CLICK, Bind( OnServerListPageUp_Activate ) )
    AddEventHandlerToButtonClass( menu, "ServerPageDownClass", UIE_CLICK, Bind( OnServerListPageDown_Activate ) )
    AddEventHandlerToButtonClass( menu, "ServerSortClass", UIE_CLICK, Bind( OnSortButton_Activate ) )
    AddEventHandlerToButtonClass( menu, "ServerFilterClass", UIE_CLICK, Bind( OnFilterButton_Activate ) )

    // file.tiles and the two label lists are indexed by scriptID: slot 0 is the top-left tile, slots run left to right,
    // then top to bottom
    file.tiles = []
    file.tiles.resize( SERVER_GRID_TILES )
    foreach ( button in GetElementsByClassname( menu, "ServerButton" ) )
        file.tiles[ button.GetScriptID().tointeger() ] = button

    file.playerLabels = []
    file.playerLabels.resize( SERVER_GRID_TILES )
    foreach ( label in GetElementsByClassname( menu, "ServerPlayers" ) )
        file.playerLabels[ label.GetScriptID().tointeger() ] = label

    file.modeLabels = []
    file.modeLabels.resize( SERVER_GRID_TILES )
    foreach ( label in GetElementsByClassname( menu, "ServerMode" ) )
        file.modeLabels[ label.GetScriptID().tointeger() ] = label

    file.playlistLabels <- []
    file.playlistLabels.resize( SERVER_GRID_TILES )
    foreach ( label in GetElementsByClassname( menu, "ServerPlaylist" ) )
        file.playlistLabels[ label.GetScriptID().tointeger() ] = label

    file.sortButton <- GetElementsByClassname( menu, "ServerSortClass" )[0]
    file.filterButton <- GetElementsByClassname( menu, "ServerFilterClass" )[0]

    file.pagingElems <- GetElementsByClassname( menu, "ServerPageUpClass" )
    file.pagingElems.extend( GetElementsByClassname( menu, "ServerPageDownClass" ) )
    file.pageLabel <- menu.GetChild( "PageLabel" )
    file.statusLabel <- menu.GetChild( "ServerStatusLabel" )

    // Page glyphs: mouse wheel images for mouse and keyboard, shoulder button glyphs while a controller is in use
    file.mouseGlyphs <- GetElementsByClassname( menu, "ServerPagingGlyphClass" )
    file.padGlyphs <- GetElementsByClassname( menu, "ServerPagingGamepadGlyphClass" )
    foreach ( elem in file.padGlyphs )
        elem.EnableKeyBindingIcons() // Without this the glyph tokens in the label text are drawn literally

    // Preview column. The same name in three fonts, largest first; ApplyServerNameFit() shows the largest one that fits.
    file.previewImage <- menu.GetChild( "NextMapImage" )
    file.versionLabel <- menu.GetChild( "ServerVersionLabel" )
    file.playerCountLabel <- menu.GetChild( "VersionLabel" )
    file.infoBackdrop <- menu.GetChild( "MapInfoBackground" )
    file.nameLabels <- [ menu.GetChild( "NextMapName" ), menu.GetChild( "NextMapNameMed" ), menu.GetChild( "NextMapNameSmall" ) ]
    file.playlistLabel <- menu.GetChild( "NextMapPack" )
    file.descLabels <- [ menu.GetChild( "NextMapDesc" ), menu.GetChild( "NextMapDescMed" ), menu.GetChild( "NextMapDescSmall" ) ]
    file.previewFitGeneration <- 0
    file.fitScale <- [ 0, 0 ]
    file.nameFitCache <- {}
    file.descFitCache <- {}
    foreach ( index, label in file.descLabels )
        label.SetAlpha( index == 0 ? 255 : 0 )
    file.playlistTopLabel <- menu.GetChild( "NextMapPlaylist" )
    file.modeBasePos <- file.playlistLabel.GetBasePos()
    file.descBasePos <- file.descLabels[0].GetBasePos()
    file.descShift <- 0 // menu units

    file.searchBox = menu.GetChild( "BtnServerSearch" )
    AddEventHandlerToButton( menu, "BtnServerSearch", UIE_LOSE_FOCUS, Bind( OnSearchBoxLooseFocus ) )

    // menu_serverbrowser.nut (the classic browser) shares these dialogs. Its Cancel handlers close them for both
    // browsers; each browser's Connect handler only acts while that browser is the one open.
    AddEventHandlerToButton( GetMenu( "DirectConnectDialog" ), "BtnConnect", UIE_CLICK, Bind( OnDirectConnectDialogButtonConnect_Activate ) )
    AddEventHandlerToButton( GetMenu( "EnterPasswordDialog" ), "BtnConnect", UIE_CLICK, Bind( OnEnterPasswordDialogButtonConnect_Activate ) )

    UpdateSortFilterButtons()
}

function OnSearchBoxLooseFocus( button )
{
    FilterAndUpdateList()
}

function ClearPreviewPane()
{
    file.previewImage.SetImage( "" )
    foreach ( label in file.nameLabels )
        label.SetText( "" )
    file.versionLabel.SetVisible( false )
    file.playerCountLabel.SetVisible( false )
    file.playlistLabel.SetText( "" )
    file.playlistTopLabel.SetText( "" )
    file.playlistTopLabel.SetVisible( false )
    SetDescriptionShift( 0 )
    file.previewServer = null
    foreach ( label in file.descLabels )
        label.SetText( "" )
}

// PollServerList returns null until the request RefreshServerTiles just dispatched has answered: the master server's list,
// or an empty list when it could not be reached (GetServerListError says why). A newer refresh supersedes this one.
function Threaded_GetServerList( generation )
{
    local list = PollServerList()
    while ( list == null )
    {
        wait 0.1
        if ( generation != file.refreshGeneration )
            return
        list = PollServerList()
    }

    file.serverList = list
    uiGlobal.serverList <- list

    // GetServerListError is native to the R1Delta SDK; without it an empty list just reads as no servers
    file.listError = ""
    if ( list.len() == 0 && "GetServerListError" in getroottable() )
        file.listError = GetServerListError()

    file.refreshing = false

    FilterAndUpdateList()
    FocusFirstServerTile()
}

function RefreshServerTiles( _button )
{
    file.refreshing = true
    file.refreshGeneration++

    DispatchServerListReq()
    thread Threaded_GetServerList( file.refreshGeneration )

    // Show the list the previous poll left behind until the new one arrives
    FilterAndUpdateList()
}

function FilterAndUpdateList()
{
    file.searchTerm = file.searchBox.GetTextEntryUTF8Text()
    file.useSearch = file.searchTerm != ""

    file.scrollRow = 0
    FilterServerList()

    UpdateShownPage()
}

function ShouldHideFull()
{
    return file.filterMode == 2 || file.filterMode == 3
}

function ShouldHideEmpty()
{
    return file.filterMode == 1 || file.filterMode == 3
}

// Master versions and GetMinimumR1DVersion() are release tags such as "v3.0.0"; the "v" must not be part of the major number
function StripVersionPrefix( version )
{
    if ( version.len() > 0 && ( version[0] == 'v' || version[0] == 'V' ) )
        return version.slice( 1 )
    return version
}

function CompareSemver(versionA, versionB)
{
    if(GetR1DVersion() == "dev")
        return 1
    local partsA = split( StripVersionPrefix( versionA ), "." )
    local partsB = split( StripVersionPrefix( versionB ), "." )

    for (local i = 0; i < max(partsA.len(), partsB.len()); i++)
    {
        local numA = (i < partsA.len()) ? partsA[i].tointeger() : 0
        local numB = (i < partsB.len()) ? partsB[i].tointeger() : 0

        if (numA < numB) return -1
        if (numA > numB) return 1
    }
    return 0
}

function FilterServerList()
{
    uiGlobal.serversArrayFiltered.clear()
    foreach ( server in uiGlobal.serverList )
    {
        if ( ShouldHideEmpty() && server.players.len() == 0)
            continue

        if ( ShouldHideFull() && server.players.len() >= server.max_players)
            continue

        if ( server.version == "" )
            continue

        local r1dVersion = GetMinimumR1DVersion()

        if( CompareSemver( server.version, r1dVersion ) < 0 )
            continue

        if (file.useSearch)
        {
            if (server.host_name.tolower().find(file.searchTerm.tolower()) == null)
                continue
        }

        uiGlobal.serversArrayFiltered.append(server)
    }

    SortServerList()
}

// Sort order of the chosen column; busiest first for players. Ties fall back to the name so the order is stable.
// The engine runs the comparator outside this file's scope: it cannot see 'file' or the other functions here, so it
// is a closure over the sort mode and does its own comparisons.
function SortServerList()
{
    local mode = file.sortMode

    uiGlobal.serversArrayFiltered.sort( function( a, b ) : ( mode )
    {
        if ( mode == SERVER_SORT_PLAYERS )
        {
            local playersA = a.players.len()
            local playersB = b.players.len()
            if ( playersA != playersB )
                return playersA < playersB ? 1 : -1
        }
        else if ( mode == SERVER_SORT_MAP )
        {
            if ( a.map_name != b.map_name )
                return a.map_name > b.map_name ? 1 : -1
        }
        else if ( mode == SERVER_SORT_MODE )
        {
            if ( a.game_mode != b.game_mode )
                return a.game_mode > b.game_mode ? 1 : -1
        }

        local nameA = a.host_name.tolower()
        local nameB = b.host_name.tolower()
        if ( nameA == nameB )
            return 0

        return nameA > nameB ? 1 : -1
    } )
}

function GetSortModeName()
{
    switch ( file.sortMode )
    {
        case SERVER_SORT_NAME:
            return "NAME"
        case SERVER_SORT_MAP:
            return "MAP"
        case SERVER_SORT_MODE:
            return "MODE"
    }

    return "PLAYERS"
}

function GetFilterModeName()
{
    switch ( file.filterMode )
    {
        case 1:
            return "EMPTY"
        case 2:
            return "FULL"
        case 3:
            return "BOTH"
    }

    return "NONE"
}

// "Players: A, B, C" for the servers' own list of connected humans (bots are not part of it)
function GetPlayerListText( server )
{
    if ( server.players.len() == 0 )
        return "Players: none"

    local text = "Players: "
    foreach ( index, player in server.players )
    {
        if ( index > 0 )
            text += ", "

        text += StripHash( player.name )
    }

    if ( text.len() > SERVER_PLAYERS_MAX_CHARS )
        text = text.slice( 0, SERVER_PLAYERS_MAX_CHARS - 2 ) + ".."

    return text
}

// What the box under the server name shows: the player list or the server's own description
function GetServerInfoText( server )
{
    if ( file.previewView == SERVER_VIEW_PLAYERS )
        return GetPlayerListText( server )

    local description = StripHash( server.description )
    if ( description.len() > SERVER_DESC_MAX_CHARS )
        description = description.slice( 0, SERVER_DESC_MAX_CHARS - 2 ) + ".."

    return description
}

// Swaps the box under the server name between the player list and the description (footer button, or right-click)
function SwitchServerPreviewView( button )
{
    file.previewView = file.previewView == SERVER_VIEW_PLAYERS ? SERVER_VIEW_ABOUT : SERVER_VIEW_PLAYERS

    if ( file.previewServer != null )
        UpdateServerPreview( file.previewServer )
}

function UpdateSortFilterButtons()
{
    file.sortButton.SetText( "SORT: " + GetSortModeName() )
    file.filterButton.SetText( "HIDE: " + GetFilterModeName() )
}

function OnSortButton_Activate( button )
{
    file.sortMode = ( file.sortMode + 1 ) % 4
    UpdateSortFilterButtons()

    file.scrollRow = 0
    SortServerList()
    UpdateShownPage()
}

function OnFilterButton_Activate( button )
{
    file.filterMode = ( file.filterMode + 1 ) % 4
    ClientCommand( "delta_ui_server_filter " + file.filterMode )
    UpdateSortFilterButtons()

    FilterAndUpdateList()
}

// Server names and descriptions arrive with '#' in them; a leading '#' would be read as a localization token
function StripHash( text )
{
    if ( !StringContains( text, "#" ) )
        return text

    local result = ""
    for ( local i = 0; i < text.len(); i++ )
    {
        if ( text.slice( i, i + 1 ) != "#" )
            result += text.slice( i, i + 1 )
    }

    return result
}

function LocalizedOr( token, fallback )
{
    local text = Localize( token )

    if ( text == null || text == "" || text == token )
        return fallback

    return text
}

function Ellipsize( text, maxChars )
{
    if ( text.len() <= maxChars )
        return text

    return text.slice( 0, maxChars - 2 ) + ".."
}

function GetServerTileName( server )
{
    local name = StripHash( server.host_name )

    if ( server.has_password )
        return "[PW] " + name

    return name
}

// Playlist names arrive as localization tokens, with or without the leading '#' ("#PL_campaign")
function GetPlaylistToken( name )
{
    if ( name.len() > 0 && name.slice( 0, 1 ) == "#" )
        return name

    return "#" + name
}

function IsCampaignServer( server )
{
    return server.playlist == CAMPAIGN
}

// Playlist names such as "Pilot Skirmish (8v8)" carry the team size; the player count is already on the tile
function StripTeamSize( text )
{
    local found = regexp( "\\([0-9]+v[0-9]+\\)" ).search( text )
    if ( found == null )
        return text

    local result = text.slice( 0, found.begin ) + text.slice( found.end )
    while ( result.len() > 0 && result.slice( result.len() - 1 ) == " " )
        result = result.slice( 0, result.len() - 1 )

    return result
}

// The playlist the server is running ("Variety Pack", "Campaign", "Private Match"...), or "" when it has none
function GetServerPlaylistName( server )
{
    if ( server.playlist_display_name == "" )
        return ""

    return StripTeamSize( LocalizedOr( GetPlaylistToken( server.playlist_display_name ), StripHash( server.playlist_display_name ) ) )
}

// The mode being played now. A lobby has no mode of its own yet: it shows the playlist it is waiting to start, so the
// playlist is not repeated above it.
function GetServerCurrentModeName( server )
{
    if ( server.map_name == "mp_lobby" )
    {
        local playlistName = GetServerPlaylistName( server )
        return playlistName == "" ? "Lobby" : playlistName
    }

    return LocalizedOr( "#GAMEMODE_" + server.game_mode, server.game_mode )
}

// The playlist gets a line above the mode (on the tile and in the preview), unless it is only the name of the mode
function ShouldShowPlaylist( playlistName, modeName )
{
    return playlistName != "" && playlistName.tolower() != modeName.tolower()
}

// Campaign missions have their own names
function GetServerMapName( server )
{
    if ( server.map_name == "mp_lobby" )
        return "Lobby"

    local fallback = LocalizedOr( "#" + server.map_name, server.map_name )

    if ( IsCampaignServer( server ) )
        return LocalizedOr( "#" + server.map_name + "_CAMPAIGN_NAME", fallback )

    return fallback
}

function GetServerImage( server )
{
    if ( server.map_name == "mp_lobby" )
        return GetDefaultLobbyBackground()

    return GetMapImage( server.map_name )
}

function GetPlayerCountText( server )
{
    return format( "%i/%i Players", server.players.len(), server.max_players )
}

// Fills every tile from the window of the filtered list starting at file.scrollRow, and the paging controls around it
function UpdateShownPage()
{
    local list = uiGlobal.serversArrayFiltered

    local totalRows = ( list.len() + SERVER_GRID_COLUMNS - 1 ) / SERVER_GRID_COLUMNS
    file.maxScrollRow = max( totalRows - SERVER_GRID_ROWS, 0 )
    file.scrollRow = clamp( file.scrollRow, 0, file.maxScrollRow )
    uiGlobal.scrollOffset = file.scrollRow * SERVER_GRID_COLUMNS

    local firstIndex = file.scrollRow * SERVER_GRID_COLUMNS

    for ( local slot = 0; slot < SERVER_GRID_TILES; slot++ )
    {
        local button = file.tiles[ slot ]
        local index = firstIndex + slot

        if ( index >= list.len() )
        {
            button.SetEnabled( false )
            button.SetVisible( false )
            file.playerLabels[ slot ].SetVisible( false )
            file.modeLabels[ slot ].SetVisible( false )
            file.playlistLabels[ slot ].SetVisible( false )
            continue
        }

        local server = list[ index ]

        button.GetChild( "MapImage" ).SetImage( GetServerImage( server ) )
        button.GetChild( "MapName" ).SetText( GetServerTileName( server ) )
        ShowTileName( button )

        file.playerLabels[ slot ].SetText( GetPlayerCountText( server ) )
        local modeName = GetServerCurrentModeName( server )
        local playlistName = GetServerPlaylistName( server )
        local showPlaylist = ShouldShowPlaylist( playlistName, modeName )

        file.modeLabels[ slot ].SetText( Ellipsize( modeName, SERVER_TILE_MODE_CHARS ) )
        file.playlistLabels[ slot ].SetText( showPlaylist ? Ellipsize( playlistName, SERVER_TILE_MODE_CHARS ) : "" )
        file.playlistLabels[ slot ].SetVisible( showPlaylist )

        button.SetEnabled( true )
        button.SetVisible( true )
        file.playerLabels[ slot ].SetVisible( true )
        file.modeLabels[ slot ].SetVisible( true )
    }

    if ( list.len() == 0 )
    {
        file.pageLabel.SetText( "NO SERVERS" )
        file.statusLabel.SetText( GetEmptyListMessage() )
        file.statusLabel.SetVisible( true )
        ClearPreviewPane()
    }
    else
    {
        local lastIndex = min( firstIndex + SERVER_GRID_TILES, list.len() )
        file.pageLabel.SetText( "SERVERS " + ( firstIndex + 1 ) + "-" + lastIndex + " OF " + list.len() )
        file.statusLabel.SetVisible( false )
    }

    local paged = file.maxScrollRow > 0
    foreach ( elem in file.pagingElems )
        elem.SetVisible( paged )

    file.controllerGlyphs = null
    UpdatePagingGlyphs()

    // The tile under focus now shows a different server
    local focusedSlot = GetFocusedSlot()
    if ( focusedSlot != null )
        OnServerButtonFocused( file.tiles[ focusedSlot ] )
}

function GetEmptyListMessage()
{
    if ( file.refreshing )
        return "Searching for servers..."

    if ( uiGlobal.serverList.len() > 0 )
        return "No servers match your search"

    if ( file.listError != "" )
        return "Server list unavailable\n" + WrapStatusText( file.listError, SERVER_STATUS_LINE_CHARS )

    return "No servers found"
}

// Breaks text at spaces into lines of at most maxChars characters. The status label does not wrap: a wrapping label
// would no longer centre its text.
function WrapStatusText( text, maxChars )
{
    local result = ""
    local line = ""

    foreach ( word in split( text, " " ) )
    {
        if ( line.len() > 0 && line.len() + 1 + word.len() > maxChars )
        {
            result += line + "\n"
            line = word
        }
        else if ( line.len() > 0 )
            line += " " + word
        else
            line = word
    }

    return result + line
}

// The engine hides the focus group's children (including the name) as focus leaves; the names should always show
function ShowTileName( button )
{
    button.GetChild( "MapNameBG" ).SetVisible( true )
    button.GetChild( "MapName" ).SetVisible( true )
}

// Re-show the names once the engine is done with the focus change
function OnServerButtonLostFocus( button )
{
    delaythread( 0.05 ) ShowTileName( button )
}

// Returns the grid slot of the focused tile, or null when focus is elsewhere (page buttons, search, footer)
function GetFocusedSlot()
{
    foreach ( slot, button in file.tiles )
    {
        if ( button.IsFocused() )
            return slot
    }

    return null
}

// Puts focus on the first tile once a list arrives, unless the player is already somewhere useful (typing a search...)
function FocusFirstServerTile()
{
    if ( uiGlobal.activeMenu != file.menu )
        return

    if ( uiGlobal.serversArrayFiltered.len() == 0 || GetFocusedSlot() != null )
        return

    local searchFocused = false
    try
    {
        searchFocused = file.searchBox.IsFocused()
    }
    catch ( e )
    {
    }

    if ( !searchFocused )
        file.tiles[ 0 ].SetFocused()
}

function OnServerButtonClicked( button )
{
    local scriptID = button.GetScriptID().tointeger()
    local serverIndex = scriptID + uiGlobal.scrollOffset

    if ( serverIndex >= uiGlobal.serversArrayFiltered.len() )
        return

    local server = uiGlobal.serversArrayFiltered[serverIndex]

    uiGlobal.currentServerChoice <- serverIndex

    local dialogData = {}
    dialogData.header <- "#ENTER_PASSWORD_HEADER"
    dialogData.detailsMessage <- "#ENTER_PASSWORD_MESSAGE"

    if( server.has_auth ) {
        ClientCommand("delta_online_auth_enable 1")
    }
    if( server.has_password )
        OpenChoiceDialog( dialogData, GetMenu( "EnterPasswordDialog" ) )
    else {
        DeregisterServerGridInput()

        if ( server.map_name == "mp_lobby" )
            AdvanceMenu( GetMenu( "LobbyMenu" ) )

        // delta_connect probes every route the server advertises (direct,
        // hole punched, LAN, Tailscale, EOS, iroh, tailcat, TURN) and
        // connects through the fastest one.
        ClientCommand( "delta_connect \"" + server.ip + ":" + server.port + "\"" )
    }
}

function OnServerButtonFocused( button )
{
    local scriptID = button.GetScriptID()
    if ( !scriptID )
        return

    file.focusSlot = scriptID.tointeger()

    local serverIndex = uiGlobal.scrollOffset + file.focusSlot
    if ( serverIndex >= uiGlobal.serversArrayFiltered.len() )
        return

    UpdateServerPreview( uiGlobal.serversArrayFiltered[ serverIndex ] )
}

// The playlist (Variety Pack, Campaign, Private Match...) gets a line above the mode being played, unless it is only the
// name of the mode. A lobby has no mode of its own yet, so it shows "Lobby".
function ShowServerPlaylistLines( server )
{
    local isLobby = server.map_name == "mp_lobby"
    local modeName = GetServerCurrentModeName( server )
    local showPlaylist = ShouldShowPlaylist( GetServerPlaylistName( server ), modeName )

    local modeLine = modeName
    if ( !isLobby )
        modeLine += " - " + GetServerMapName( server )
    if ( server.has_password )
        modeLine += " - PASSWORD"

    file.playlistTopLabel.SetText( showPlaylist ? GetServerPlaylistName( server ) : "" )
    file.playlistTopLabel.SetVisible( showPlaylist )
    file.playlistLabel.SetText( modeLine )
    SetDescriptionShift( showPlaylist ? SERVER_INFO_PLAYLIST_SHIFT : 0 )
}

// Moves the mode line and the description down to make room for the playlist line (menu units)
function SetDescriptionShift( shift )
{
    if ( shift == file.descShift )
        return

    file.descShift = shift

    local scale = GetContentScaleFactor( file.menu )[1]
    file.playlistLabel.SetPos( file.modeBasePos[0], file.modeBasePos[1] + shift * scale )
    foreach ( label in file.descLabels )
        label.SetPos( file.descBasePos[0], file.descBasePos[1] + shift * scale )
}

function UpdateServerPreview( server )
{
    file.previewImage.SetImage( GetServerImage( server ) )

    local name = StripHash( server.host_name )
    foreach ( label in file.nameLabels )
        label.SetText( name )

    file.versionLabel.SetText( server.version )
    file.versionLabel.SetVisible( true )
    file.playerCountLabel.SetText( GetPlayerCountText( server ) )
    file.playerCountLabel.SetVisible( true )

    ShowServerPlaylistLines( server )

    file.previewServer = server

    local description = GetServerInfoText( server )
    foreach ( label in file.descLabels )
        label.SetText( description )

    ShowServerTextFit( name, description )
}

// The name and the description are each the same text in three fonts, largest first, and only the largest one that fits is
// shown (see MeasureNameFit / MeasureDescriptionFit). A label only reports its new size a few frames after SetText, so the
// choice for a text is made once, remembered, and shown straight away the next time. Text that has not been measured yet is
// hidden until it has, so the player never sees it in a font that is about to change.
function ShowServerTextFit( name, description )
{
    // Sizes depend on the resolution
    local scale = GetContentScaleFactor( file.menu )
    if ( scale[0] != file.fitScale[0] || scale[1] != file.fitScale[1] )
    {
        file.fitScale = [ scale[0], scale[1] ]
        file.nameFitCache = {}
        file.descFitCache = {}
    }

    local nameKnown = name in file.nameFitCache
    // The room for the description depends on whether the playlist line pushes it down
    local descriptionKey = file.descShift + "|" + description
    local descriptionKnown = descriptionKey in file.descFitCache

    if ( nameKnown )
        ApplyNameFit( file.nameFitCache[ name ] )
    else
        HideLabels( file.nameLabels )

    if ( descriptionKnown )
        ApplyDescriptionFit( file.descFitCache[ descriptionKey ] )
    else
        HideLabels( file.descLabels )

    file.previewFitGeneration++
    if ( !nameKnown || !descriptionKnown )
        thread FitServerText( file.previewFitGeneration, name, descriptionKey )
}

function HideLabels( labels )
{
    foreach ( label in labels )
        label.SetAlpha( 0 )
}

function ApplyNameFit( chosen )
{
    foreach ( index, label in file.nameLabels )
        label.SetAlpha( index == chosen ? 255 : 0 )
}

function ApplyDescriptionFit( fit )
{
    foreach ( index, label in file.descLabels )
        label.SetAlpha( index == fit.index ? 255 : 0 )

    file.infoBackdrop.SetHeight( fit.height )
}

// The index of the largest name font that fits the backdrop. The labels size themselves to their text, so their width is
// the true text width.
function MeasureNameFit()
{
    local scale = GetContentScaleFactor( file.menu )[0]
    local available = file.infoBackdrop.GetWidth() - ( SERVER_INFO_TEXT_INSET + SERVER_INFO_TEXT_MARGIN ) * scale

    foreach ( index, label in file.nameLabels )
    {
        if ( label.GetWidth() <= available )
            return index
    }

    return file.nameLabels.len() - 1 // nothing fits: use the smallest
}

// The largest description font that fits between the top of the backdrop and its maximum height, and the backdrop height
// that goes with it (never below its base height). The labels size themselves to their text, so their height is the true
// text height.
function MeasureDescriptionFit()
{
    local scale = GetContentScaleFactor( file.menu )[1]
    local available = ( SERVER_INFO_MAX_HEIGHT - SERVER_INFO_DESC_OFFSET - file.descShift - SERVER_INFO_PADDING ) * scale

    local chosen = file.descLabels.len() - 1 // nothing fits: use the smallest
    foreach ( index, label in file.descLabels )
    {
        if ( label.GetHeight() <= available )
        {
            chosen = index
            break
        }
    }

    local contentHeight = ( SERVER_INFO_DESC_OFFSET + file.descShift + SERVER_INFO_PADDING ) * scale + file.descLabels[ chosen ].GetHeight()

    local fit = {}
    fit.index <- chosen
    fit.height <- clamp( contentHeight, SERVER_INFO_MIN_HEIGHT * scale, SERVER_INFO_MAX_HEIGHT * scale )
    return fit
}

// Waits until the labels have settled (at least three frames, then until the readings stop changing), measures both texts,
// remembers the choices and shows them. A newer preview supersedes this one.
function FitServerText( generation, name, descriptionKey )
{
    EndSignal( uiGlobal.signalDummy, "OnCloseServerBrowser" )

    local lastSize = -1
    for ( local i = 0; i < 10; i++ )
    {
        WaitFrame()

        if ( generation != file.previewFitGeneration )
            return

        local size = 0
        foreach ( label in file.nameLabels )
            size += label.GetWidth()
        foreach ( label in file.descLabels )
            size += label.GetHeight()

        if ( i >= 2 && size == lastSize )
            break
        lastSize = size
    }

    local nameFit = MeasureNameFit()
    local descriptionFit = MeasureDescriptionFit()

    file.nameFitCache[ name ] <- nameFit
    file.descFitCache[ descriptionKey ] <- descriptionFit

    ApplyNameFit( nameFit )
    ApplyDescriptionFit( descriptionFit )
}

// Moves the visible window by rowDelta rows. Keeps focus on the same column when a tile is focused.
function ScrollServerGrid( rowDelta )
{
    if ( uiGlobal.activeMenu != file.menu )
        return

    local newRow = clamp( file.scrollRow + rowDelta, 0, file.maxScrollRow )
    if ( newRow == file.scrollRow )
        return

    local focusedSlot = GetFocusedSlot()

    file.scrollRow = newRow
    UpdateShownPage()

    if ( focusedSlot == null )
        return

    // The last page can have empty tiles; fall back to the last server that is still shown
    local shownTiles = min( uiGlobal.serversArrayFiltered.len() - file.scrollRow * SERVER_GRID_COLUMNS, SERVER_GRID_TILES )
    local target = file.tiles[ min( focusedSlot, shownTiles - 1 ) ]

    if ( target.IsFocused() )
        OnServerButtonFocused( target ) // Same tile, new server: refresh the preview
    else
        target.SetFocused()
}

function OnServerListScrollUp_Activate(...)
{
    ScrollServerGrid( -1 )
}

function OnServerListScrollDown_Activate(...)
{
    ScrollServerGrid( 1 )
}

function OnServerListPageUp_Activate(...)
{
    ScrollServerGrid( -SERVER_GRID_PAGE_ROWS )
}

function OnServerListPageDown_Activate(...)
{
    ScrollServerGrid( SERVER_GRID_PAGE_ROWS )
}

// Right-clicking a server swaps the box under its name between the player list and the description
function OnServerGridRightClick(...)
{
    if ( uiGlobal.activeMenu != file.menu || GetFocusedSlot() == null )
        return

    SwitchServerPreviewView( null )
}

// Up on the top row / down on the bottom row scrolls the grid instead of leaving it
function OnServerGridNavUp(...)
{
    local slot = GetFocusedSlot()
    if ( slot != null && slot < SERVER_GRID_COLUMNS )
        ScrollServerGrid( -1 )
}

function OnServerGridNavDown(...)
{
    local slot = GetFocusedSlot()
    if ( slot != null && slot >= SERVER_GRID_TILES - SERVER_GRID_COLUMNS )
        ScrollServerGrid( 1 )
}

// Scrolls one row when the focused tile is on the edge row in the direction of travel
function ScrollServerGridFromSlot( rowDelta, slot )
{
    if ( rowDelta < 0 && slot < SERVER_GRID_COLUMNS )
        ScrollServerGrid( -1 )
    else if ( rowDelta > 0 && slot >= SERVER_GRID_TILES - SERVER_GRID_COLUMNS )
        ScrollServerGrid( 1 )
}

// Shows the wheel or the shoulder button glyphs (next to PREVIOUS PAGE / NEXT PAGE) for the active input device
function UpdatePagingGlyphs()
{
    local controller = IsControllerModeActive()
    if ( controller == file.controllerGlyphs )
        return

    file.controllerGlyphs = controller

    local paged = file.maxScrollRow > 0
    foreach ( elem in file.mouseGlyphs )
        elem.SetVisible( paged && !controller )
    foreach ( elem in file.padGlyphs )
        elem.SetVisible( paged && controller )
}

// Controller buttons are polled rather than registered with RegisterButtonPressedCallback: gamepad buttons never reach
// those callbacks while a menu is open (the menu consumes them), but InputIsButtonDown still sees them.
// LB / RB page, Y opens Direct Connect, right stick click swaps the player list and the description; pushing the stick or
// d-pad past the top or bottom row scrolls like the mouse wheel.
function MonitorServerBrowserController()
{
    EndSignal( uiGlobal.signalDummy, "OnCloseServerBrowser" )

    local pageButtons = [ BUTTON_SHOULDER_LEFT, BUTTON_SHOULDER_RIGHT, BUTTON_Y, BUTTON_STICK_RIGHT ]
    local scrollButtons = [ BUTTON_DPAD_UP, BUTTON_DPAD_DOWN, STICK1_UP, STICK1_DOWN ] // repeat while held

    local wasDown = {}
    local nextRepeat = {}
    foreach ( button in pageButtons )
        wasDown[ button ] <- InputIsButtonDown( button ) // Whatever opened the menu may still be held
    foreach ( button in scrollButtons )
    {
        wasDown[ button ] <- InputIsButtonDown( button )
        nextRepeat[ button ] <- 0
    }

    local prevSlot = GetFocusedSlot()

    while ( 1 )
    {
        UpdatePagingGlyphs()

        if ( IsControllerModeActive() && uiGlobal.activeMenu == file.menu )
        {
            foreach ( button in pageButtons )
            {
                local isDown = InputIsButtonDown( button )
                if ( isDown && !wasDown[ button ] )
                {
                    if ( button == BUTTON_SHOULDER_LEFT )
                        OnServerListPageUp_Activate() // LB = previous page
                    else if ( button == BUTTON_SHOULDER_RIGHT )
                        OnServerListPageDown_Activate() // RB = next page
                    else if ( uiGlobal.activeDialog == null && button == BUTTON_Y )
                        OpenDirectConnectDialog_Activate( null ) // Y = direct connect
                    else if ( uiGlobal.activeDialog == null && button == BUTTON_STICK_RIGHT )
                        SwitchServerPreviewView( null ) // right stick click = player list / description
                }

                wasDown[ button ] = isDown
            }

            foreach ( button in scrollButtons )
            {
                local isDown = InputIsButtonDown( button )
                local fire = false

                if ( isDown && !wasDown[ button ] )
                {
                    fire = true
                    nextRepeat[ button ] = Time() + SERVER_GRID_REPEAT_DELAY
                }
                else if ( isDown && Time() >= nextRepeat[ button ] )
                {
                    fire = true
                    nextRepeat[ button ] = Time() + SERVER_GRID_REPEAT_RATE
                }

                wasDown[ button ] = isDown

                // The engine may already have moved focus this frame, so judge the edge by where focus was before the press
                if ( fire && prevSlot != null )
                {
                    if ( button == BUTTON_DPAD_UP || button == STICK1_UP )
                        ScrollServerGridFromSlot( -1, prevSlot )
                    else
                        ScrollServerGridFromSlot( 1, prevSlot )
                }
            }
        }

        prevSlot = GetFocusedSlot()
        WaitFrame()
    }
}

function OnOpenServerBrowserTilesMenu( menu )
{
    // Called when the menu is opened
    if ( !( "menu" in file ) )
        return

    file.menu = menu

    file.filterMode = GetConVarInt( "delta_ui_server_filter" )
    UpdateSortFilterButtons()

    // Clear any previous search
    file.searchTerm = ""
    if ( file.searchBox != null )
        file.searchBox.SetUTF8Text( "" )

    file.scrollRow = 0
    uiGlobal.scrollOffset <- 0
    uiGlobal.currentServerChoice <- 0
    file.focusSlot = 0

    RefreshServerTiles( null )
    FocusFirstServerTile()

    DeregisterServerBrowserInput()
    RegisterServerBrowserInput()

    thread MonitorServerBrowserController()
}

function OnCloseServerBrowserTilesMenu( menu )
{
    Signal( uiGlobal.signalDummy, "OnCloseServerBrowser" )
    DeregisterServerBrowserInput()
}

// The engine throws when a callback is registered twice or deregistered when it is not registered.
// Menus can be left without OnClose running (level change, disconnect), so both directions are guarded.
function GetServerBrowserInputBindings()
{
    return [
        [ KEY_ENTER, OnSearchBoxLooseFocus ],
        [ BUTTON_X, RefreshServerTiles ],
    ]
}

function GetServerGridInputBindings()
{
    return [
        [ MOUSE_WHEEL_UP, OnServerListScrollUp_Activate ],
        [ MOUSE_RIGHT, OnServerGridRightClick ],
        [ MOUSE_WHEEL_DOWN, OnServerListScrollDown_Activate ],
        [ KEY_UP, OnServerGridNavUp ],
        [ KEY_DOWN, OnServerGridNavDown ],
        [ KEY_PAGEUP, OnServerListPageUp_Activate ],
        [ KEY_PAGEDOWN, OnServerListPageDown_Activate ],
    ]
}

function RegisterServerBrowserInput()
{
    foreach ( binding in GetServerBrowserInputBindings() )
    {
        try
        {
            RegisterButtonPressedCallback( binding[0], binding[1] )
        }
        catch ( e )
        {
        }
    }

    foreach ( binding in GetServerGridInputBindings() )
    {
        try
        {
            RegisterButtonPressedCallback( binding[0], binding[1] )
        }
        catch ( e )
        {
        }
    }
}

function DeregisterServerBrowserInput()
{
    foreach ( binding in GetServerBrowserInputBindings() )
    {
        try
        {
            DeregisterButtonPressedCallback( binding[0], binding[1] )
        }
        catch ( e )
        {
        }
    }

    DeregisterServerGridInput()
}

// The grid input alone: dropped when leaving for a server while the rest stays until the menu closes
function DeregisterServerGridInput()
{
    foreach ( binding in GetServerGridInputBindings() )
    {
        try
        {
            DeregisterButtonPressedCallback( binding[0], binding[1] )
        }
        catch ( e )
        {
        }
    }
}

function OnDirectConnectDialogButtonConnect_Activate( button )
{
    if ( uiGlobal.activeMenu != file.menu )
        return

    local str = button.GetParent().GetChild( "LblConnectTo" ).GetTextEntryUTF8Text()

	if(str == "")
		return

    if ( !regexp( "^[0-9a-zA-Z:._\\-]+$" ).match( str ) )
        return

    DeregisterServerGridInput()

    AdvanceMenu( GetMenu( "LobbyMenu" ) )

    ClientCommand( GetDirectConnectCommand( str ) + "\"" + str + "\"" )
	CloseDialog( true )
}

function OnEnterPasswordDialogButtonConnect_Activate( button )
{
    if ( uiGlobal.activeDialog == null || uiGlobal.activeMenu != file.menu )
        return

    local str = uiGlobal.lblEnterPswd.GetTextEntryUTF8Text()

    if ( str == null )
        return
    if(str == "")
        return

    local server = uiGlobal.serversArrayFiltered[uiGlobal.currentServerChoice]

    try {
        DeregisterButtonPressedCallback( KEY_ENTER, OnSearchBoxLooseFocus )
        RegisterButtonPressedCallback( KEY_ENTER, OnSearchBoxLooseFocus )
        DeregisterServerGridInput()
    } catch ( e )
    { }

    if ( server.map_name == "mp_lobby" )
        AdvanceMenu( GetMenu( "LobbyMenu" ) )

    ClientCommand( "password " + str )
    ClientCommand( "delta_connect \"" + server.ip + ":" + server.port + "\"" )
    CloseDialog( true )
}