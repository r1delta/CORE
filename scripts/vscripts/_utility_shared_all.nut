
function PrintObject( obj, indent, depth, maxDepth )
{
	if ( IsTable( obj ) )
	{
		if ( depth >= maxDepth )
		{
			printl( "{...}" )
			return
		}

		printl( "{" )
		foreach ( k, v in obj )
		{
			print( TableIndent( indent + 2 ) + k + " = " )
			PrintObject( v, indent + 2, depth + 1, maxDepth )
		}
		printl( TableIndent( indent ) + "}" )
	}
	else if ( IsArray( obj ) )
	{
		if ( depth >= maxDepth )
		{
			printl( "[...]" )
			return
		}

		printl( "[" )
		foreach ( v in obj )
		{
			print( TableIndent( indent + 2 ) )
			PrintObject( v, indent + 2, depth + 1, maxDepth )
		}
		printl( TableIndent( indent ) + "]" )
	}
	else if ( obj != null )
	{
		printl( "" + obj )
	}
	else
	{
		printl( "<null>" )
	}
}



function FunctionToString( func )
{
	Assert( func, "No function passed" )
	Assert( type( func ) == "function", "Type " + type( func ) + " is not a function" )

	return func.getinfos().name
}

// dump the stack trace to the console
function DumpStack( offset = 1 )
{
	for ( local i = offset; i < 20; i++ )
	{
		if ( !( "src" in getstackinfos(i) ) )
			break
		printl( i + " File : " + getstackinfos(i)["src"] + " [" + getstackinfos(i)["line"] + "]\n    Function : " + getstackinfos(i)["func"] + "() " )
	}
}

function DumpPreviousFunction()
{
	local i = 3
	if ( !( "src" in getstackinfos(i) ) )
		return
	printl( "Called from: " + getstackinfos(i)["src"] + " [" + getstackinfos(i)["line"] + "] : " + getstackinfos(i)["func"] + "() " )
}

function GetPreviousFunction()
{
	local i = 3
	if ( !( "src" in getstackinfos(i) ) )
		return ""
	return "Called from: " + getstackinfos(i)["src"] + " [" + getstackinfos(i)["line"] + "] : " + getstackinfos(i)["func"] + "() "
}

function IsNewThread()
{
	//return threads.GetCurrentThread().co == getthread()
	local i = 0
	for ( i = 0; i < 20; i++ )
	{
		if ( !( "src" in getstackinfos(i) ) )
			break
	}

	return i == 3
}

function AssertParameters( func, paramCount, paramDesc )
{
	local funcInfos = func.getinfos()
	local funcName = funcInfos.name
	// subtract one from the param count for the hidden "this" object
	Assert( funcInfos.parameters.len() == (paramCount + 1), "Function \"" + funcName +"\" must have exactly " + paramCount + " parameters (" + paramDesc + ")." )

}


function PrintTable( tbl, indent = 0, maxDepth = 4 )
{
	print( TableIndent( indent ) )
	PrintObject( tbl, indent, 0, maxDepth )
}

function Bind( func )
{
	// If you want to run a file-scoped function from outside the file
	// you have to bind its environment when you store the variable.
	return func.bindenv( this )
}

function TableIndent( indent )
{
	return ("                                            ").slice( 0, indent )
}

function ArrayRandomize( array )
{
	local temp, tempIndex

	for ( local i = 0; i < array.len(); i++ )
	{
		temp = array[i]
		tempIndex = i + RandomInt( array.len() - i )

		array[i] = array[tempIndex]
		array[tempIndex] = temp
	}
}

function ArrayRemove( array, remove )
{
	Assert( type( array ) == "array" )

	foreach ( index, ent in array )
	{
		if ( ent == remove )
		{
			array.remove( index )
			break
		}
	}
}

function GetCurrentPlaylistVarInt( val, useVal )
{
	local result = GetCurrentPlaylistVarOrUseValue( val, useVal + "" )
	if ( result == null || result == "" )
		return 0

	return result.tointeger()
}

if ( !( "CodeRandomInt" in getroottable() ) )
{
	// Just wrap the functions once, if this script is re-run.

	// Change RandomInt to go from 0 to 1 - max.
	CodeRandomInt <- RandomInt
	function RandomInt( num, opmax = null )
	{
		if ( opmax != null )
			return CodeRandomInt( num, opmax - 1 )

		return CodeRandomInt( 0, num - 1 )
	}
	RegisterFunctionDesc( "RandomInt", "If one number is supplied, generate a random number between 0 and that number minus one. If two numbers, return a random number between parm 1 and parm 2 minus one." )
}

// Return a random entry from an array
function Random( array )
{
	Assert( type( array ) == "array", "Not an array" )
	if ( array.len() == 0 )
		return null

	local index = RandomInt( 0, array.len() )
	return array[ index ]
}

function GetCinematicMode()
{
	return GetCurrentPlaylistVarInt( "cinematic_mode", 0 )
}

function GetClassicMPMode()
{
	if ( IsTrainingLevel() )
		return false

	return GetCurrentPlaylistVarInt( "classic_mp", 0 )
}

function IsTrainingLevel()
{
	if ( !IsTrainingMode() )
		return false

	if ( IsUI() )
	{
		local levelname = GetActiveLevel()
		if ( !levelname )
			return false

		return levelname == "mp_trainer" || levelname == "mp_npe"
	}
	else
		return level.isTrainingLevel
}

function IsTrainingMode()
{
	if ( !IsServer() && !IsConnected() )
		return false

	return GetCurrentPlaylistName() == "training"
}

function SortLowest( a, b )
{
	if ( a > b )
		return 1

	if ( a < b )
		return -1

	return 0
}

function SortHighest( a, b )
{
	if ( a < b )
		return 1

	if ( a > b )
		return -1

	return 0
}

function min( a, b )
{
	if ( a < b )
		return a
	else
		return b
}

function max( a, b )
{
	if ( a > b )
		return a
	else
		return b
}

function fsel( A, B, C )
{
	if ( A >= 0 )
		return B;
	else
		return C;
}

function deg_sin( angle )
{
	return ( sin( angle * (PI/180) ) )
}

function deg_cos( angle )
{
	return ( cos( angle * (PI/180) ) )
}

// Debug print of Titanfall Online's Survival scripts: "[digm] <calling function>() - <arguments>". Prints at developer 1 and up.
function print_digm( ... )
{
	if ( vargc <= 0 )
		return

	local developerLevel = IsUI() ? GetDeveloperLevel() : developer()
	if ( developerLevel <= 0 )
		return

	local msg = vargv[0]
	for ( local i = 1; i < vargc; i++ )
		msg = (msg + " " + vargv[i])

	printl( "[digm] " + getstackinfos(2).func + "() - " + msg )
}

function IsLobby()
{
	if ( IsUI() )
		return GetActiveLevel() == "mp_lobby"
	else
		return ( GetMapName() == "mp_lobby" )
}

function GetEnemyTeam( team )
{
	Assert( team == TEAM_IMC || team == TEAM_MILITIA || ( team >= TEAM_SPECTRE && team < TEAM_COUNT ) )

	//if ( IsFFABased() )
	//	return team

	// Survival, as in Titanfall Online: TEAM_SPECTRE -> TEAM_SURVIVAL0 -> ... -> TEAM_SURVIVAL_LAST -> TEAM_SPECTRE
	if ( team >= TEAM_SPECTRE && team < TEAM_SURVIVAL_LAST )
		return team + 1
	if ( team == TEAM_SURVIVAL_LAST )
		return TEAM_SPECTRE

	if ( team == TEAM_IMC )
		return TEAM_MILITIA
	else
		return TEAM_IMC
}

// The multi team modes: Fireteam (four teams of three, plus a neutral AI force on TEAM_SPECTRE) and Wingman FFA (eight
// teams of two). Their players are on the first GetMultiTeamCount() teams from TEAM_SURVIVAL0 up, each team's score is
// the engine's team score, and level.nv.winningTeam is one team number (TEAM_UNASSIGNED for a draw). Survival has its own
// rules and is not one of them.
function GetMultiTeamModeName()
{
	// The UI has no GameRules. (IsUI() is false for code the UI runs from the console.)
	if ( !( "GameRules" in getroottable() ) )
	{
		// the private match lobby is on the teams of the mode it has selected (menu/_lobby.nut)
		if ( IsConnected() && IsLobby() && IsPrivateMatch() )
		{
			local lobbyMode = GetModeNameForEnum( level.ui.privatematch_mode )
			return lobbyMode != null ? lobbyMode : ""
		}

		return GetConVarString( "mp_gamemode" )
	}

	return GameRules.GetGameMode()
}

function IsMultiTeamMode()
{
	local gameMode = GetMultiTeamModeName()
	return gameMode == FIRETEAM || gameMode == WINGMAN_FFA
}

// The three functions below answer for the given mode, or for the mode being played. The private match lobby asks for the
// mode that is selected there (menu/_lobby.nut, ui/menu_lobby.nut).

// Players in a team. 0 in every other mode.
function GetMultiTeamSize( gameMode = null )
{
	switch ( gameMode == null ? GetMultiTeamModeName() : gameMode )
	{
		case FIRETEAM:
			return 3

		case WINGMAN_FFA:
			return 2
	}

	return 0
}

// Number of teams. 0 in every other mode.
function GetMultiTeamCount( gameMode = null )
{
	switch ( gameMode == null ? GetMultiTeamModeName() : gameMode )
	{
		case FIRETEAM:
			return 4

		case WINGMAN_FFA:
			return 8
	}

	return 0
}

// The team numbers the mode uses, from TEAM_SURVIVAL0 up. Empty in every other mode.
function GetMultiTeams( gameMode = null )
{
	local teams = []
	local count = GetMultiTeamCount( gameMode )
	for ( local i = 0; i < count; i++ )
		teams.append( TEAM_SURVIVAL0 + i )

	return teams
}

// The team a player joins in a multi team mode when he has none of its teams yet, from the players each team has (team ->
// count, for every team of the mode). Fireteam spreads the players over its teams: the team with the fewest, so four
// players are one on each team and six are two, two, one and one. Wingman FFA fills its teams one after the other: the
// first team with room, and the team with the fewest once all are full. The first of the teams wins a tie.
function PickMultiTeam( counts, gameMode = null )
{
	if ( gameMode == null )
		gameMode = GetMultiTeamModeName()

	local teamSize = GetMultiTeamSize( gameMode )
	local pickedTeam = null
	foreach ( team in GetMultiTeams( gameMode ) )
	{
		if ( gameMode != FIRETEAM && counts[ team ] < teamSize )
			return team

		if ( pickedTeam == null || counts[ team ] < counts[ pickedTeam ] )
			pickedTeam = team
	}

	return pickedTeam
}

// Fireteam's four teams are factions, from TEAM_SURVIVAL0 up. Each has:
//   name            its name, a string token
//   logo            its insignia. The Kodai and Delta Squad ones are the Titan insignias "Kodai Mining" and "Broken Star"
//                   (the second in R1Delta's red) as logo materials.
//   look            TEAM_IMC or TEAM_MILITIA: the side whose models and skins its Pilots and Titans have, which every
//                   client shows them with (MultiTeam_ApplyFactionLook in client/cl_gamemode_multi_team.nut)
//   playerSettings  the player settings its players get in place of their loadout's, where they are Spectres
//                   (MultiTeam_OnPlayerRespawned in mp/_multi_team.nut). null for a faction of Pilots. The settings
//                   give the body and the first person arms, and give them again when the player leaves a Titan.
//   titanSkin       the skin of its Titans, a livery the Atlas, Ogre and Stryder bodies of the CORE files have there
//                   (tools/port-work/survival/fireteam_liveries.py), in place of the side's skin and the insignia; null
//                   for the side's. Delta Squad: RED-1, an Ogre in R1Delta's red, the red-striped Stryder. Kodai: Titanfall
//                   Online liveries in Kodai's yellow. Their emblems are the faction's insignia, not the IMC's.
//   titanArmsSkin   the same livery on the Titan's arms of the first person view (models/weapons/arms/<chassis>pov.mdl)
// Kodai Industries are the Militia's Spectres and Delta Squad the IMC's. The Spectres of the neutral force are the
// corporate ones (mp/_ai_soldiers.nut).
function GetFireteamFaction( team )
{
	local factions = [
		{ name = "#TEAM_MCOR", logo = "../ui/scoreboard_mcorp_logo", look = TEAM_MILITIA, playerSettings = null, titanSkin = null, titanArmsSkin = null },
		{ name = "#FIRETEAM_TEAM_KODAI", logo = "../ui/scoreboard_kodai_logo", look = TEAM_MILITIA, playerSettings = "pilot_spectre_militia", titanSkin = 228, titanArmsSkin = 3 },
		{ name = "#TEAM_IMC", logo = "../ui/scoreboard_imc_logo", look = TEAM_IMC, playerSettings = null, titanSkin = null, titanArmsSkin = null },
		{ name = "#FIRETEAM_TEAM_DELTA", logo = "../ui/scoreboard_delta_squad_logo", look = TEAM_IMC, playerSettings = "pilot_spectre", titanSkin = 227, titanArmsSkin = 2 },
	]

	local index = team - TEAM_SURVIVAL0
	return ( index >= 0 && index < factions.len() ) ? factions[ index ] : null
}

// The name of one of the mode's teams, as a string token. The teams of the modes without factions have the engine's team
// names ("Team 1" ...).
function GetMultiTeamNameToken( team, gameMode = null )
{
	local faction = ( gameMode == null ? GetMultiTeamModeName() : gameMode ) == FIRETEAM ? GetFireteamFaction( team ) : null
	return faction != null ? faction.name : "#TEAM_SURVIVAL" + ( team - TEAM_SURVIVAL0 )
}

// The insignia of one of the mode's teams, as an image: Fireteam's factions have theirs, Wingman FFA's duos the Titan
// insignias of the generations ("Gen 1 Emblem" for the first). null in a mode with neither: there a player sees his own
// team as the IMC and every other as the Militia.
function GetMultiTeamLogo( team, gameMode = null )
{
	local mode = gameMode == null ? GetMultiTeamModeName() : gameMode
	if ( mode == WINGMAN_FFA )
		return "../models/titans/custom_decals/decal_pack_01/titan_decal_gen" + ( team - TEAM_SURVIVAL0 + 1 ) + "_menu"

	local faction = mode == FIRETEAM ? GetFireteamFaction( team ) : null
	return faction != null ? faction.logo : null
}

// The stock side (TEAM_IMC or TEAM_MILITIA) whose pictures stand for a team, as in the loadout menus. A team above the
// Militia has the IMC's models (the engine picks the Militia's for the Militia only), except Fireteam's factions on the
// Militia's side (GetFireteamFaction).
function GetTeamSide( team )
{
	if ( team == TEAM_IMC || team == TEAM_MILITIA )
		return team

	local faction = GetMultiTeamModeName() == FIRETEAM ? GetFireteamFaction( team ) : null
	return faction != null ? faction.look : TEAM_IMC
}

// Fireteam and Wingman FFA: the team a player picked in the private match lobby, null if he has none. The engine puts a
// player back on the IMC or the Militia at every level change, so the lobby (Lobby_StoreMultiTeamPicks in menu/_lobby.nut)
// writes the picks into playlist var overrides, which the server keeps from level to level: MULTI_TEAM_PICK_VAR + N is
// "<player UID> <team>". Server only.
const MULTI_TEAM_PICK_VAR = "multi_team_pick_"
const MULTI_TEAM_PICK_COUNT = 16

function GetMultiTeamLobbyPick( player )
{
	local uid = player.GetUID() + ""
	for ( local i = 0; i < MULTI_TEAM_PICK_COUNT; i++ )
	{
		local value = GetCurrentPlaylistVarOrUseValue( MULTI_TEAM_PICK_VAR + i, "" )
		if ( value == null || value == "" )
			continue

		local pick = split( value, " " )
		if ( pick.len() == 2 && pick[ 0 ] == uid )
			return pick[ 1 ].tointeger()
	}

	return null
}

function GetMapDisplayName( mapname )
{
	if ( mapname == "mp_npe" && !IsTrainingMode() )
		return "#" + mapname + "_MULTIPLAYER"
	else
		return "#" + mapname
}

function GetCampaignMapDisplayName( mapname )
{
	return "#" + mapname + "_CAMPAIGN_NAME"
}

function GetMapDisplayDesc( mapname )
{
	if ( mapname == "mp_npe" && !IsTrainingMode() )
		return "#" + mapname + "_MULTIPLAYER_CLASSIC_DESC"
	else
		return "#" + mapname + "_CLASSIC_DESC"
}

// The maps Survival has crate points for: Nexus and Swampland with Titanfall Online's own, and the maps of
// mp/_gamemode_survival_item_points.nut. tools/port-work/survival/crate_points.py build writes the lines between the two
// marks, and the same maps into the survival playlist.
// survival maps begin
function IsSurvivalMap( mapName )
{
	switch ( mapName )
	{
		case "mp_nexus":
		case "mp_swampland":
		case "mp_airbase":
		case "mp_angel_city":
		case "mp_backwater":
		case "mp_black_water_canal":
		case "mp_boneyard":
		case "mp_box":
		case "mp_coliseum":
		case "mp_coliseum_column":
		case "mp_colony":
		case "mp_colony02":
		case "mp_complex3":
		case "mp_corporate":
		case "mp_crashsite3":
		case "mp_drydock":
		case "mp_eden":
		case "mp_forwardbase_kodai":
		case "mp_fracture":
		case "mp_glitch":
		case "mp_grave":
		case "mp_harmony_mines":
		case "mp_haven":
		case "mp_homestead":
		case "mp_lagoon":
		case "mp_lf_deck":
		case "mp_lf_meadow":
		case "mp_lf_stacks":
		case "mp_lf_township":
		case "mp_lf_traffic":
		case "mp_lf_uma":
		case "mp_mia":
		case "mp_nest2":
		case "mp_o2":
		case "mp_outpost_207":
		case "mp_overlook":
		case "mp_relic":
		case "mp_relic02":
		case "mp_rise":
		case "mp_runoff":
		case "mp_sandtrap":
		case "mp_smugglers_cove":
		case "mp_switchback":
		case "mp_thaw":
		case "mp_training_ground":
		case "mp_wargames":
		case "mp_zone_18":
			return true
	}

	return false
}
// survival maps end

// The converted Titanfall 2 maps are DLC group 5. dlc5_enabled is recomputed from the installed Titanfall 2 files.
const R2_MAP_DLC_GROUP = 5

function IsTitanfall2Map( mapName )
{
	return GetDLCMapGroupForMap( mapName ) == R2_MAP_DLC_GROUP
}

// The stock script natives (IsDLCMapGroupEnabledForLocalPlayer) only know the groups 1 to 3 and answer false for the
// Titanfall Online and Titanfall 2 groups, so those are read from the per-group userinfo convar instead. UI only.
function LocalPlayerOwnsDLCMapGroup( group )
{
	if ( group < 1 )
		return true
	if ( group <= 3 )
		return IsDLCMapGroupEnabledForLocalPlayer( group )
	return GetConVarInt( "dlc" + group + "_enabled" ) == 1
}

// The ePrivateMatchModes a converted Titanfall 2 map can be played in, from the private match list of Titanfall 2:
// the Live Fire maps only have the small map modes (Hardpoint, CTF, Pilot Skirmish, Marked For Death), the two Coliseum
// maps are 1v1 arenas, every other map has the full set. Co-op (Frontier Defense) exists on the maps with a
// towerdefense script.
function GetTitanfall2MapModes( mapName )
{
	switch ( mapName )
	{
		case "mp_coliseum":
		case "mp_coliseum_column":
			return [ "tdm", "ttdm", "ffa" ]

		case "mp_lf_stacks":
		case "mp_lf_traffic":
			return [ "cp", "ps", "lf", "mfd", "mfdp" ]

		case "mp_lf_deck":
		case "mp_lf_meadow":
		case "mp_lf_township":
		case "mp_lf_uma":
			return [ "cp", "ps", "lf", "mfd", "mfdp", "coop" ]
	}

	return [ "at", "cp", "lts", "tdm", "mfd", "mfdp", "ps", "lf", "ttdm", "ffa", "coop" ]
}

// M.I.A., Nest, Box and Certification are not in the Hardpoint, Frontier Defense or campaign playlists: Frontier Defense in
// particular has no setup for M.I.A. (16 minute start, error models) or Certification.
function IsSpecialMap( mapName )
{
	return mapName == "mp_mia" || mapName == "mp_nest2" || mapName == "mp_box" || mapName == "mp_npe"
}

// false for a map that does not have the given ePrivateMatchModes name (Titanfall 2 maps and special maps); true for every other map.
// Survival (and its Trios playlist) runs on the maps it has crate points for.
function MapSupportsMode( mapName, modeName )
{
	if ( GetGameModeOfPrivateMatchMode( modeName ) == SURVIVAL )
		return IsSurvivalMap( mapName )

	// Defuse runs on Nest, the one map with its bomb sites
	if ( modeName == BIG_BROTHER )
		return mapName == "mp_nest2"

	if ( IsSpecialMap( mapName ) )
		return modeName != CAPTURE_POINT && modeName != COOPERATIVE && modeName != CAMPAIGN

	if ( !IsTitanfall2Map( mapName ) )
		return true

	return ArrayContains( GetTitanfall2MapModes( mapName ), modeName )
}

// The picture of a map for the map picker, the lobby, the server browser and the end of game card: the loading screen of the map. The
// converted Titanfall 2 maps use the UI image "r2/loadscreens/<map>" (the loading screen, served by the game from the Titanfall 2 install:
// materials/vgui/r2/loadscreens; "../loadscreens/<map>_widescreen" is not served for them), a player without it gets the default lobby background (UI only).
function GetMapImage( mapName )
{
	if ( IsTitanfall2Map( mapName ) )
	{
		if ( IsUI() && !LocalPlayerOwnsDLCMapGroup( R2_MAP_DLC_GROUP ) )
			return GetDefaultLobbyBackground()

		return "r2/loadscreens/" + mapName
	}

	return "../loadscreens/" + mapName + "_widescreen"
}

function ArrayContains( array, testVal )
{
	Assert( type( array ) == "array" )

	foreach ( key, val in array )
	{
		if ( val == testVal )
			return true
	}

	return false
}

function GetIndexInArray( array, val )
{
	foreach( i, v in array )
	{
		if ( val == v )
			return i
	}
	return -1
}

function StringContains( string, searchString )
{
	local ex = regexp( searchString )
	local res = ex.search(string)
	return ( res != null )
}

function StringReplace( string, searchString, replaceString )
{
	local ex = regexp( searchString )
	local res = ex.search(string)
	if ( res != null )
	{
		local part1 = ""
		local part2 = ""

		part1 = string.slice( 0, res.begin )
		part2 = string.slice( res.end, string.len() )

		string = part1 + replaceString.tostring() + part2
	}
	return string
}

function RoundToNearestInt( value )
{
	return floor( value + 0.5 )
}

function RoundToNearestMultiplier( value, multiplier )
{
	local remainder = value % multiplier

	value -= remainder

	if ( remainder >= ( multiplier / 2 ) )
		value += multiplier

	return value
}

function DevEverythingUnlocked()
{
	return EverythingUnlockedConVarEnabled()
}

function IsPlayerEverythingUnlocked( player = null )
{
	// assume this is uiscript
	if ( player == null )
	{
		local value = GetPersistentVar( "delta.everythingUnlocked" )

		return value ? true : false
	}

	return player.GetPersistentVar( "delta.everythingUnlocked" ) ? true : false
}

function MapIsValidForPersistence( mapName )
{
	return PersistenceEnumValueIsValid( "maps", mapName )
}

function GetTimesPlayedMap( mapName, player = null )
{
	if ( !IsUI() )
		Assert( IsValid( player ) )

	local numModes = PersistenceGetEnumCount( "gameModes" )
	if ( !MapIsValidForPersistence( mapName ) )
		return 0

	local statVarName = GetPersistentStatVar( "game_stats", "game_completed" )
	local fixedSaveVar
	local timesPlayed = 0
	for ( local modeIndex = 0 ; modeIndex < numModes ; modeIndex++ )
	{
		fixedSaveVar = statVarName
		fixedSaveVar = StatStringReplace( fixedSaveVar, "%mapname%", mapName )
		fixedSaveVar = StatStringReplace( fixedSaveVar, "%gamemode%", modeIndex )
		timesPlayed += IsUI()? GetPersistentVar( fixedSaveVar ) : player.GetPersistentVar( fixedSaveVar )
	}

	return timesPlayed
}

function StatStringReplace( string, searchString, replaceString )
{
	local ex = regexp( searchString )
	local res = ex.search(string)
	if ( res != null )
	{
		local part1 = ""
		local part2 = ""

		part1 = string.slice( 0, res.begin )
		part2 = string.slice( res.end, string.len() )

		string = part1 + replaceString.tostring() + part2
	}
	return string
}

function GetAllModesAndMapsCompleteData( player = null )
{
	if ( !IsUI() )
		Assert( IsValid( player ) )

	// hard coded list of shipping maps and modes
	local modes = []
	modes.append( "tdm" )
	modes.append( "cp" )
	modes.append( "at" )
	modes.append( "ctf" )
	modes.append( "lts" )

	local maps = []
	maps.append( "mp_airbase" )
	maps.append( "mp_angel_city" )
	maps.append( "mp_boneyard" )
	maps.append( "mp_colony" )
	maps.append( "mp_corporate" )
	maps.append( "mp_fracture" )
	maps.append( "mp_lagoon" )
	maps.append( "mp_nexus" )
	maps.append( "mp_o2" )
	maps.append( "mp_outpost_207" )
	maps.append( "mp_overlook" )
	maps.append( "mp_relic" )
	maps.append( "mp_rise" )
	maps.append( "mp_smugglers_cove" )
	maps.append( "mp_training_ground" )

	local data = {}
	data.required <- modes.len() * maps.len()
	data.progress <- 0

	local currentMap = null
	local currentMode = null
	if ( !IsLobby() && !IsUI() )
	{
		currentMap = GetMapName()
		currentMode = GameRules.GetGameMode()
	}

	local statVarName = GetPersistentStatVar( "game_stats", "game_completed" )
	local fixedSaveVar
	foreach( mode in modes )
	{
		foreach( map in maps )
		{
			fixedSaveVar = statVarName
			fixedSaveVar = StatStringReplace( fixedSaveVar, "%mapname%", map )
			fixedSaveVar = StatStringReplace( fixedSaveVar, "%gamemode%", mode )

			if ( map == currentMap && mode == currentMode )
			{
				data.progress++
				continue
			}

			local timesPlayed = IsUI()? GetPersistentVar( fixedSaveVar ) : player.GetPersistentVar( fixedSaveVar )
			if ( timesPlayed > 0 )
				data.progress++
		}
	}

	return data
}

function Daily_GetCurrentTime()
{
	// Returns the unix timestap offset to the timezone we want to use
	return GetUnixTimestamp() + DAILY_RESET_TIME_ZONE_OFFSET * SECONDS_PER_HOUR
}

function Daily_GetDay( timeStamp = null )
{
	// Returns an integer for what day it is. Each day is +1 from previous day
	if ( timeStamp == null )
		timeStamp = Daily_GetCurrentTime()
	return (timeStamp / SECONDS_PER_DAY).tointeger()
}

function Daily_SecondsTillDayEnd()
{
	// Returns the number of seconds left in the current day. This can be used in a timer to count down till the end of the day when dailies reset
	local currentDayStart = Daily_GetDay() * SECONDS_PER_DAY
	return currentDayStart + SECONDS_PER_DAY - Daily_GetCurrentTime()
}

function GetPersistenceEnumAsArray( persistenceEnumName )
{
	local enumSize = PersistenceGetEnumCount( persistenceEnumName )
	local returnArray = []
	for ( local i = 0 ; i < enumSize ; i++ )
	{
		returnArray.append( PersistenceGetEnumItemNameForIndex( persistenceEnumName, i ) )
	}

	return returnArray
}

function GetCampaignLevelIndex( mapName )
{
	if ( mapName in campaignMaps )
		return campaignMaps[ mapName ]
	return null
}

// Server and client: whether the player plays this match with the Rank Chip on, as the server decided (mp/_ranked.nut).
// UI: whether the player has the Rank Chip turned on.
function PlayerPlayingRanked( player = null )
{
	if ( IsUI() )
		return GetPersistentVar( "ranked.isPlayingRanked" )

	return level.rankedPlayEnabled && player.IsPlayingRanked()
}

function SkillToString( val )
{
	// Don't show .0 for ints
	if ( val % 1 == 0 )
		return format( "%i", val )

	return format( "%.1f", val )
}

function SkillToPerformance( val )
{
	return ( val * 100 ).tointeger()
}

function ShouldSetGoldTierStar( mapName, modeName, player = null, usePreviousScores = false )
{
	if ( !IsUI() )
	{
		Assert( player != null )
		Assert( player.IsPlayer() )
	}

	if ( !PersistenceEnumValueIsValid( "maps", mapName ) )
		return false

	if ( !PersistenceEnumValueIsValid( "gameModesWithStars", modeName ) )
		return false

	local scores = GetStarBestScores( mapName, modeName, player )
	local scoreToBeat = GetStarScoreRequirements( modeName , mapName )[MAX_STAR_COUNT]
	local score
	if ( usePreviousScores )
		score = scores.previous
	else
		score = scores.now

	if ( score >= scoreToBeat )//scoreToBeat )
		return true

	return false
}

function GetStarsForScores( mapName, modeName, player = null )
{
	if ( !IsUI() )
	{
		Assert( player != null )
		Assert( player.IsPlayer() )
	}

	local starCounts = {}
	starCounts.now <- 0
	starCounts.previous <- 0

	if ( !PersistenceEnumValueIsValid( "maps", mapName ) )
		return starCounts

	if ( !PersistenceEnumValueIsValid( "gameModesWithStars", modeName ) )
		return starCounts

	local scores = GetStarBestScores( mapName, modeName, player )
	local scoreReqs = GetStarScoreRequirements( modeName, mapName )

	for( local i = 0; i < MAX_STAR_COUNT; i ++ )
	{
		local score = scoreReqs[i]
		if ( scores.now >= score )
			starCounts.now++
		if ( scores.previous >= score )
			starCounts.previous++
	}

	return starCounts
}

function GetStarBestScores( mapName, modeName, player = null )
{
	if ( !IsUI() )
	{
		Assert( player != null )
		Assert( player.IsPlayer() )
	}

	// Maps and modes outside the persistence enums (converted Titanfall 2 maps, modes without stars) store no scores.
	// Callers read .now/.previous, so this must be a table like the stored case, not a bare integer.
	if ( !PersistenceEnumValueIsValid( "maps", mapName ) || !PersistenceEnumValueIsValid( "gameModesWithStars", modeName ) )
		return { now = 0, previous = 0 }

	local scores = {}

	local varName = "mapStars[" + mapName + "].bestScore[" + modeName + "]"
	scores.now <- IsUI() ? GetPersistentVar( varName ) : player.GetPersistentVar( varName )

	varName = "mapStars[" + mapName + "].previousBestScore[" + modeName + "]"
	scores.previous <- IsUI() ? GetPersistentVar( varName ) : player.GetPersistentVar( varName )

	return scores
}

function GetStarScoreRequirements( modeName, mapName = null )
{
	Assert( modeName in GAMETYPE_STAR_SCORE_REQUIREMENT )
	if ( modeName == COOPERATIVE )
	{
		if ( !( mapName in COOP_STAR_SCORE_REQUIREMENT ) )
			return COOP_STAR_SCORE_REQUIREMENT[ "default" ]	// so that we don't break test maps etc.

		return COOP_STAR_SCORE_REQUIREMENT[ mapName ]
	}

	return GAMETYPE_STAR_SCORE_REQUIREMENT[ modeName ]
}

function GetTotalMapStarsForMode( modeName, player = null )
{
	if ( !IsUI() )
	{
		Assert( player != null )
		Assert( player.IsPlayer() )
	}

	local mapCount = PersistenceGetEnumCount( "maps" )
	local mapName = null
	local totalStars = 0
	for ( local i = 0 ; i < mapCount ; i++ )
	{
		mapName = PersistenceGetEnumItemNameForIndex( "maps", i )
		totalStars += GetStarsForScores( mapName, modeName, player ).now
	}

	return totalStars
}

function Coop_GetMaxTeamScore( mapName = null )
{
	//Coop gives 3 stars for 90% completion, but this returns the max possible value.
	if ( mapName == null )
		mapName = GetMapName()

	if ( developer() > 0 && !( mapName in COOP_STAR_SCORE_REQUIREMENT ) )
		return COOP_STAR_SCORE_REQUIREMENT[ "default" ][MAX_STAR_COUNT]	// so that we don't break test maps etc.

	Assert( mapName in COOP_STAR_SCORE_REQUIREMENT )
	return COOP_STAR_SCORE_REQUIREMENT[ mapName ][MAX_STAR_COUNT]
}

function SecondsToDHMS( seconds )
{
	local times = {}

	// extract days
	times["d"] <- floor( seconds / SECONDS_PER_DAY )

	// extract hours
	local hourSeconds = seconds % SECONDS_PER_DAY
	times["h"] <- floor( hourSeconds / SECONDS_PER_HOUR )

	// extract minutes
	local minuteSeconds = hourSeconds % SECONDS_PER_HOUR
	times["m"] <- floor( minuteSeconds / SECONDS_PER_MINUTE )

	// extract the remaining seconds
	local remainingSeconds = minuteSeconds % SECONDS_PER_MINUTE
	times["s"] <- ceil( remainingSeconds )

	return times
}

function __YearToDays(y)
{
	return (y)*365 + (y)/4 - (y)/100 + (y)/400
}

function GetUnixTimeParts( unixtime = null )
{
	// Chad's function to convert unix time to month, day, year, hours, minutes, seconds. Used for ranked play seasons

	local timeParts = {}
	timeParts["year"] <- null
	timeParts["month"] <- null
	timeParts["day"] <- null
	timeParts["hour"] <- null
	timeParts["minute"] <- null
	timeParts["second"] <- null

	if ( unixtime == null )
		unixtime = Daily_GetCurrentTime()

	// Get hours / minutes / seconds

	timeParts["second"] = unixtime % 60
	unixtime /= 60

	timeParts["minute"] = unixtime % 60
	unixtime /= 60

	timeParts["hour"] = unixtime % 24
	unixtime /= 24

	// unixtime is now days since 01/01/1970 UTC * Rebaseline to the Common Era

	unixtime += 719499

	// Roll forward looking for the year. Have to start at 1969 because the year we calculate here
	// runs from March, so January and February 1970 will come out as 1969

	for ( timeParts["year"] = 1969 ; unixtime > __YearToDays( timeParts["year"] + 1 ) + 30 ; timeParts["year"]++ )
	{
	}

	// We have our "year", so subtract off the days accounted for by full years.
	unixtime -= __YearToDays( timeParts["year"] )

	// unixtime is now number of days we are into the year (remembering that March 1 is the first day of the "year" still)

	// Roll forward looking for the month. 1 = March through to 12 = February
	for ( timeParts["month"] = 1 ; timeParts["month"] < 12 && unixtime > 367 * ( timeParts["month"] + 1 ) / 12 ; timeParts["month"]++ )
	{
	}

	// Subtract off the days accounted for by full months
	unixtime -= 367 * timeParts["month"] / 12

	// unixtime is now number of days we are into the month

	// Adjust the month/year so that 1 = January, and years start where we usually expect them to
	timeParts["month"] += 2
	if ( timeParts["month"] > 12 )
	{
		timeParts["month"] -= 12
		timeParts["year"]++
	}

	timeParts["day"] = unixtime

	//printt( "Current Date and Time:" )
	//printt( "    ", timeParts["month"] + "/" + timeParts["day"] + "/" + timeParts["year"], "-", timeParts["hour"] + ":" + timeParts["minute"] + ":" + timeParts["second"] )
	return timeParts
}

function PrintTimeParts( table )
{
	printt( "    ", table["month"] + "/" + table["day"] + "/" + table["year"], "-", table["hour"] + ":" + table["minute"] + ":" + table["second"] )
}

function IsPrivateMatch()
{
    if( !IsServer() && !IsConnected() )
        return false

    // since vanilla will reload the playlists we can get away with using a bogus default value since it shouldn't exist
	// this will 100% fall apart if we run loadPlaylists in mp_lobby, but should probably be fine since we always hit frontend when hosting
	if( GetCurrentPlaylistVarInt( "private_match", 2 ) == 2)
		return GetCurrentPlaylistName() == "private_match" && GetConVarInt("sv_lobbyType") == 1
	if( IsLobby() )
		return GetCurrentPlaylistName() == "private_match" && GetConVarInt("sv_lobbyType") == 1
	else
	{
    	return ( GetCurrentPlaylistVarInt( "private_match", 0 ) == 1 ) && ( GetConVarInt("sv_lobbyType") == 1 )
	}
}

function FNV1A( str )
{
	local hash = 2166136261
	local prime = 16777619

	for ( local i = 0; i < str.len(); i++ )
	{
		hash = hash ^ str[i]
		hash *= prime
	}

	return hash
}

function StringReplaceAll(original, find, replace)
{
    local result = ""
    local pos = 0
    local find_len = find.len()

    if (find_len == 0)
        return original


    while (true)
    {
        local index = original.find(find, pos)

        if (index == null)
        {
            local remaining = original.slice(pos, original.len())
            result += remaining
            break
        }

        local before = original.slice(pos, index);
        result += before + replace;

        pos = index + find_len;
    }

    return result;
}

function WaitFrame()
{
	//Don't use wait 0 since it doesn't actually wait a game frame. For example, if you have a client loop that does wait 0 even if the game is paused the loop will still run
	wait 0.0001
}

function IsNonDeltaPrivateMatch()
{
	if ( IsPrivateMatch() && !IsDelta() )
		return true

	return false
}

function IsFFABased()
{
	if ( IsUI() )
		return level.ui.ffaBased

	return level.nv.ffaBased
}

// For easier copy pastes when printing
// (vector : (-560.000000, 544.000000, 352.031250)) -> Vector( -560, 544, 352.031 )
function PrettyVector( vec )
{
    return "Vector( " + vec.x + ", " + vec.y + ", " + vec.z + " )"
}

function PrintVector( vec )
{
	printt( PrettyVector( vec ) )
}

function IsTitanOnlyMode()
{
	if ( !IsServer() && !IsConnected() )
		return false

	switch ( GetConVarString( "mp_gamemode" ) )
	{
		case TITAN_BRAWL:
		case TURBO_TITAN_BRAWL:
		case TURBO_TITAN_FFA:
		case TITAN_BRAWL_AUTO:
		case TITAN_FFA:
		case TITAN_MFD:
		case TITAN_MFD_PRO:
			return true
			break

		default:
			return false
			break
	}
}

function IsTurboTitanMode()
{
	if ( !IsServer() && !IsConnected() )
		return false

	local mode = GetConVarString( "mp_gamemode" )
	return mode == TURBO_TITAN_BRAWL || mode == TURBO_TITAN_FFA
}

// Time it takes a Titan's Core to build, in seconds. The turbo modes build it in half the time.
function GetTitanCoreBuildTime()
{
	local buildTime = GetCurrentPlaylistVarInt( "titan_core_build_time", TITAN_CORE_BUILD_TIME )

	if ( IsTurboTitanMode() )
		buildTime = ( buildTime * TURBO_CORE_BUILD_TIME_SCALE ).tointeger()

	return buildTime
}

// A private match mode (ePrivateMatchModes) is a game mode, and the match runs the playlist of the same name
// (GameRules_ChangeMap). Survival Trios is the playlist SURVIVAL_TRIOS of the game mode SURVIVAL, so for that mode the game
// mode (mp_gamemode, GAMETYPE, the prefix of its playlist vars such as survival_timelimit) is SURVIVAL.
function GetGameModeOfPrivateMatchMode( modeName )
{
	if ( modeName == SURVIVAL_TRIOS )
		return SURVIVAL

	return modeName
}

function IsMultiGamemodePlaylist( playlist = null )
{
	if ( !IsServer() && !IsConnected() )
		return false

	if ( !playlist )
		playlist = GetCurrentPlaylistName()

	switch ( playlist )
	{
		case CAMPAIGN:
		case VARIETY_PACK:
		case DEADLY_GROUND:
		case "all_mini":
			return true
	}

	return false
}
