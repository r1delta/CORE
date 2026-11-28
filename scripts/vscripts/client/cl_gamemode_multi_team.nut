// Fireteam and Wingman FFA, client side. In these modes (IsMultiTeamMode in _utility_shared_all.nut) the players are on the
// teams TEAM_SURVIVAL0 and up, Fireteam's neutral AI is on TEAM_SPECTRE, and every team's score is the engine's team score.
// The helpers that read teams and scores are in _utility_client.nut ("The multi team modes").
//
// This script has:
// - the score bar: the team's name and score against those of the best other team (MultiTeam_UpdateScoreBars);
// - the faction look: the server gives every team the IMC's models, and this client shows every team but the one it views
//   from, and the neutral AI, as the Militia (MultiTeam_ApplyFactionLook);
// - the music and the intro screen of the IMC for every team.
// The scoreboard of these modes is ShowScoreboardGroups in cl_scoreboard.nut.

const MULTI_TEAM_SCORE_BARS_PERIOD = 0.1
const MULTI_TEAM_LOOK_SWEEP_PERIOD = 0.5

// the insignias of the mode's teams, where it has them (MultiTeam_GetTeamLogo in _utility_client.nut)
foreach ( team in GetMultiTeams() )
{
	if ( GetMultiTeamLogo( team ) != null )
		PrecacheHUDMaterial( GetMultiTeamLogo( team ) )
}

function main()
{
	// A player's own team is the IMC to him: it has the IMC's music, and the IMC's intro screen should the server show one.
	// The tables are shared, so what a level registers for the IMC later is theirs too.
	foreach ( team in GetMultiTeams() )
	{
		level.musicForTeam[ team ] <- level.musicForTeam[ TEAM_IMC ]

		if ( "introScreen" in level )
			level.introScreen[ team ] <- level.introScreen[ TEAM_IMC ]
	}

	// The team this client sees as the IMC, null while there is none. Read by VMTCallback_TitanDamageColor too.
	level.multiTeamViewTeam <- null

	file.factionModels <- null		// model name in lower case -> the model's look, see MultiTeam_InitFactionModels
	file.titanDecalCount <- 0
	file.lookProps <- {}			// the prop_dynamics that have one of those models
	file.settingModel <- false
	file.lookSkins <- {}			// entity index -> the skin set on it here and the one it had, see MultiTeam_RestoreSkin

	AddCreateCallback( "titan_cockpit", MultiTeam_CockpitCreated )
	AddCreateMainHudCallback( MultiTeam_MainHudCreated )

	AddCreateCallback( "player", MultiTeam_EntityCreated )
	AddCreateCallback( "npc_titan", MultiTeam_EntityCreated )
	AddCreateCallback( "npc_soldier", MultiTeam_EntityCreated )
	AddCreateCallback( "npc_spectre", MultiTeam_EntityCreated )
	AddCreateCallback( "prop_dynamic", MultiTeam_PropCreated )
	AddOnModelChangedCallback( MultiTeam_ModelChanged )
	AddOnPlayerTeamChangedCallback( MultiTeam_PlayerTeamChanged )
	AddKillReplayStartedCallback( MultiTeam_UpdateFactionLook )
	AddKillReplayEndedCallback( MultiTeam_UpdateFactionLook )
	AddCallback_OnClientScriptInit( MultiTeam_ClientScriptInit )
}

function MultiTeam_ClientScriptInit( player )
{
	thread MultiTeam_FactionLookThink()
}


// ---------------------------------------------------------------------------------------------------------------------
// Score bar. The main HUD (MainHud_InitScoreBars in cl_main_hud.nut) makes the bars for two teams: the friendly bar is
// the team's of the player the HUD is for, the enemy bar the best other team's.
// ---------------------------------------------------------------------------------------------------------------------

// The HUD of a cockpit: the local player's, or that of the player he watches
function MultiTeam_CockpitCreated( cockpit, isRecreate )
{
	// the score bars are hidden during a kill replay
	if ( IsWatchingKillReplay() )
		return

	// a cockpit that is neither a Pilot's nor a Titan's has no HUD
	if ( !( "mainVGUI" in cockpit.s ) )
		return

	thread MultiTeam_ScoreBarsThink( cockpit.s.mainVGUI, GetLocalViewPlayer() )
}

// The HUD the local player has while he is dead
function MultiTeam_MainHudCreated( vgui, player )
{
	thread MultiTeam_ScoreBarsThink( vgui, player )
}

function MultiTeam_ScoreBarsThink( vgui, player )
{
	if ( !( "scoreboardProgressBars" in vgui.s ) )
		return

	vgui.EndSignal( "OnDestroy" )
	player.EndSignal( "OnDestroy" )

	// The main HUD goes back to the two team bars of the engine when the player changes team, so the bars are written
	// again every time
	for ( ;; )
	{
		MultiTeam_UpdateScoreBars( vgui.s.scoreboardProgressBars, player )
		wait MULTI_TEAM_SCORE_BARS_PERIOD
	}
}

function MultiTeam_UpdateScoreBars( scoreBars, player )
{
	local standings = GetMultiTeamStandings()
	local scoreLimit = GetScoreLimit_FromPlaylist()

	local team = player.GetTeam()
	if ( IsMultiTeamNumber( team ) )
	{
		MultiTeam_SetScoreBar( scoreBars.ScoresFriendly, scoreBars.Friendly_Number, scoreBars.Friendly_Team, team, GameRules.GetTeamScore( team ), scoreLimit )
		scoreBars.GameInfo_Icon.SetImage( MultiTeam_GetTeamLogo( team, true ) )
	}
	else
	{
		// a player on none of the teams has no score
		team = null
		MultiTeam_SetScoreBar( scoreBars.ScoresFriendly, scoreBars.Friendly_Number, scoreBars.Friendly_Team, null, 0, scoreLimit )
	}

	local leadingOpponent = GetMultiTeamLeadingOpponent( standings, team )
	if ( leadingOpponent != null )
		MultiTeam_SetScoreBar( scoreBars.ScoresEnemy, scoreBars.Enemy_Number, scoreBars.Enemy_Team, leadingOpponent.team, leadingOpponent.score, scoreLimit )
	else
		MultiTeam_SetScoreBar( scoreBars.ScoresEnemy, scoreBars.Enemy_Number, scoreBars.Enemy_Team, null, 0, scoreLimit )
}

// Writes one bar with its two labels. A null team leaves the bar empty and the labels blank.
function MultiTeam_SetScoreBar( bar, numberLabel, nameLabel, team, score, scoreLimit )
{
	bar.SetBarProgressSource( ProgressSource.PROGRESS_SOURCE_SCRIPTED )
	bar.SetBarProgressRemap( 0, scoreLimit, 0.011, 0.96 )
	bar.SetBarProgress( max( 0, min( score, scoreLimit ) ) )

	numberLabel.DisableAutoText()
	nameLabel.DisableAutoText()

	if ( team == null )
	{
		numberLabel.SetText( "" )
		nameLabel.SetText( "" )
		return
	}

	numberLabel.SetText( score.tostring() )
	nameLabel.SetText( GetMultiTeamNameToken( team ) )
}


// ---------------------------------------------------------------------------------------------------------------------
// Faction look. The server gives the players of every team, their Titans and the neutral AI the look of the IMC (or of
// the Militia, for the neutral grunts). Only the model and the skin of an entity are changed, on this client only: the
// other side's model where the two sides have a model each, its skin where they share one.
// - Fireteam's teams are factions (GetFireteamFaction), each on one of the two sides: every client shows a faction's
//   Pilots and Titans with its side's look, the local player's own included. The bodies of the Spectre factions are the
//   server's (a Spectre's model cannot be swapped here) and the neutral AI keeps the models the server gave it.
// - In Wingman FFA the team this client views from (GetMultiTeamViewTeam) keeps the IMC look and every other team gets
//   the Militia one. The local player's own entities keep what the server gave them.
//
// The server sets a model again whenever it likes (respawn, class change, becoming a Titan and back, the kill replay),
// which undoes the look. It is put back when the entity is created here, when its model changes, when a player changes
// team, when a kill replay starts or ends, and every MULTI_TEAM_LOOK_SWEEP_PERIOD seconds for what those miss.
// ---------------------------------------------------------------------------------------------------------------------

// The models that have a look for each faction. Only models every match has loaded are in here: the body models of the
// Pilot and Titan classes of the loadouts, and the AI models mp/_ai_soldiers.nut precaches for both factions in any mode.
function MultiTeam_InitFactionModels()
{
	file.factionModels = {}
	file.titanDecalCount = PersistenceGetEnumCount( "titanDecals" )

	// each class's settings name its body for both factions
	foreach ( item in GetAllItemsOfType( itemType.PILOT_SETFILE ) )
		MultiTeam_AddFactionModels( GetPlayerSettingsFieldForClassName( item.ref, "bodymodel_imc" ), GetPlayerSettingsFieldForClassName( item.ref, "bodymodel_militia" ), false )

	foreach ( item in GetAllItemsOfType( itemType.TITAN_SETFILE ) )
		MultiTeam_AddFactionModels( GetPlayerSettingsFieldForClassName( item.ref, "bodymodel_imc" ), GetPlayerSettingsFieldForClassName( item.ref, "bodymodel_militia" ), true )

	// the grunts and Spectres of the two factions
	MultiTeam_AddFactionModels( TEAM_IMC_GRUNT_MDL, TEAM_MILITIA_GRUNT_MDL, false )
	MultiTeam_AddFactionModels( TEAM_IMC_ROCKET_GRUNT_MDL, TEAM_MILITIA_ROCKET_GRUNT_MDL, false )
	MultiTeam_AddFactionModels( IMC_SPECTRE_MODEL, MILITIA_SPECTRE_MODEL, false )

	// the hatch panel on a Titan's back is an entity of its own, with the Titan's skin
	foreach ( titanModel, hatchModel in level.hatchModels )
	{
		if ( titanModel.tolower() in file.factionModels )
			MultiTeam_AddFactionModels( hatchModel, hatchModel, true )
	}
}

// A body model field of a class's settings is a model name, with ":" and a skin number after it in the settings files
function MultiTeam_GetModelName( settingsField )
{
	if ( settingsField == null )
		return ""

	local end = settingsField.find( ".mdl" )
	if ( end == null )
		return ""

	return settingsField.slice( 0, end + 4 )
}

function MultiTeam_AddFactionModels( imcModel, militiaModel, isTitan )
{
	imcModel = MultiTeam_GetModelName( imcModel )
	militiaModel = MultiTeam_GetModelName( militiaModel )
	if ( imcModel == "" || militiaModel == "" )
		return

	local look = {}
	look.models <- {}
	look.models[ TEAM_IMC ] <- imcModel
	look.models[ TEAM_MILITIA ] <- militiaModel
	look.isSkin <- imcModel.tolower() == militiaModel.tolower()	// one model for both factions: the faction is its skin
	look.isTitan <- isTitan

	file.factionModels[ imcModel.tolower() ] <- look
	file.factionModels[ militiaModel.tolower() ] <- look
}

// The skin of the given faction for a skin of a model both factions share. The plain skins are 0 for the IMC and 1 for the
// Militia. A Titan with a decal has the skin of the decal for its team: see CreateTitanDecalData in _items.nut, the IMC
// ones are 2 + the decal's index and the Militia ones 1 + the index + the number of decals. Any other skin stays.
function MultiTeam_GetFactionSkin( skin, faction, isTitan )
{
	local decalCount = isTitan ? file.titanDecalCount : 0

	if ( faction == TEAM_MILITIA )
	{
		if ( skin == 0 )
			return 1

		if ( skin >= 2 && skin <= decalCount + 1 )
			return skin + decalCount - 1
	}
	else
	{
		if ( skin == 1 )
			return 0

		if ( skin > decalCount + 1 && skin <= decalCount * 2 )
			return skin - decalCount + 1
	}

	return skin
}

// The local player's own entities keep what the server gave them
function MultiTeam_IsLocalPlayersEntity( ent )
{
	local clientPlayer = GetLocalClientPlayer()
	if ( ent == clientPlayer )
		return true

	if ( ent.IsPlayer() || ent.IsNPC() )
		return ent.GetBossPlayer() == clientPlayer

	// a prop hangs on its owner: a hatch panel on its Titan
	local parentEnt = ent.GetParent()
	if ( IsValid( parentEnt ) && ( parentEnt.IsPlayer() || parentEnt.IsNPC() ) )
		return MultiTeam_IsLocalPlayersEntity( parentEnt )

	return false
}

function MultiTeam_ApplyFactionLook( ent )
{
	// setting a model below can bring this client's model change callback back here
	if ( file.settingModel )
		return

	if ( !IsValid( ent ) )
		return

	local viewTeam = level.multiTeamViewTeam
	if ( viewTeam == null )
		return

	local team = ent.GetTeam()
	if ( team != TEAM_SPECTRE && !IsMultiTeamNumber( team ) )
		return

	local faction
	if ( GAMETYPE == FIRETEAM )
	{
		local fireteamFaction = GetFireteamFaction( team )
		faction = fireteamFaction != null ? fireteamFaction.look : null
		if ( faction == null )
			return
	}
	else
	{
		if ( MultiTeam_IsLocalPlayersEntity( ent ) )
			return

		faction = team == viewTeam ? TEAM_IMC : TEAM_MILITIA
	}

	local modelName = ent.GetModelName()
	if ( !modelName )
		return

	if ( file.factionModels == null )
		MultiTeam_InitFactionModels()

	// a model with no counterpart is left alone
	modelName = modelName.tolower()
	local look = ( modelName in file.factionModels ) ? file.factionModels[ modelName ] : null

	// only a model the two sides share has its side in its skin
	if ( look == null || !look.isSkin )
		MultiTeam_RestoreSkin( ent )

	if ( look == null )
		return

	// a Spectre faction's players have their bodies from their player settings; its Titans take the look
	if ( GAMETYPE == FIRETEAM && !look.isTitan && GetFireteamFaction( team ).playerSettings != null )
		return

	if ( !look.isSkin )
	{
		local model = look.models[ faction ]
		if ( model.tolower() == modelName )
			return

		file.settingModel = true
		try
		{
			ent.SetModel( model )
		}
		catch ( error )
		{
			file.settingModel = false
			throw error
		}
		file.settingModel = false
		return
	}

	if ( !( "GetSkin" in ent ) || !( "SetSkin" in ent ) )
		return

	local skin = ent.GetSkin()
	local factionSkin = MultiTeam_GetFactionSkin( skin, faction, look.isTitan )
	if ( factionSkin != skin )
	{
		file.lookSkins[ ent.GetEntIndex() ] <- { ent = ent, skin = factionSkin, was = skin }
		ent.SetSkin( factionSkin )
	}
}

// A skin set here stays on the entity until the server sends another, and a player is one entity as a Titan and as a
// Pilot: the Militia skin of his Titan (1) was still on him when he left it, and on a Spectre's body that skin draws
// nothing. So an entity whose model no longer has its side in its skin gets back the skin it had.
function MultiTeam_RestoreSkin( ent )
{
	local index = ent.GetEntIndex()
	if ( !( index in file.lookSkins ) )
		return

	local record = file.lookSkins[ index ]
	delete file.lookSkins[ index ]

	if ( record.ent == ent && ( "GetSkin" in ent ) && ent.GetSkin() == record.skin )
		ent.SetSkin( record.was )
}

function MultiTeam_EntityCreated( ent, isRecreate )
{
	MultiTeam_ApplyFactionLook( ent )
}

// Props are not listed anywhere on the client, so the ones that have a faction model are kept for the sweep: the hatch
// panel of a Titan, the copy of a Pilot's body the server makes for a Titan sequence
function MultiTeam_PropCreated( prop, isRecreate )
{
	local modelName = prop.GetModelName()
	if ( !modelName )
		return

	if ( file.factionModels == null )
		MultiTeam_InitFactionModels()

	if ( !( modelName.tolower() in file.factionModels ) )
		return

	file.lookProps[ prop ] <- prop
	MultiTeam_ApplyFactionLook( prop )
}

function MultiTeam_ModelChanged( ent )
{
	switch ( ent.GetSignifierName() )
	{
		case "player":
		case "npc_titan":
		case "npc_soldier":
		case "npc_spectre":
			MultiTeam_ApplyFactionLook( ent )
			break

		case "prop_dynamic":
			MultiTeam_PropCreated( ent, false )
			break
	}
}

function MultiTeam_PlayerTeamChanged( player )
{
	// the local player's change turns everyone's look around, another player's only his own and his Titan's
	MultiTeam_UpdateFactionLook()
}

function MultiTeam_FactionLookThink()
{
	for ( ;; )
	{
		MultiTeam_UpdateFactionLook()
		wait MULTI_TEAM_LOOK_SWEEP_PERIOD
	}
}

// Gives every entity that has one the look it is to have for the team this client views from now
function MultiTeam_UpdateFactionLook()
{
	level.multiTeamViewTeam = GetMultiTeamViewTeam()

	foreach ( player in GetPlayerArray() )
		MultiTeam_ApplyFactionLook( player )

	foreach ( npc in GetNPCArrayByClass( "npc_titan" ) )
		MultiTeam_ApplyFactionLook( npc )

	foreach ( npc in GetNPCArrayByClass( "npc_soldier" ) )
		MultiTeam_ApplyFactionLook( npc )

	foreach ( npc in GetNPCArrayByClass( "npc_spectre" ) )
		MultiTeam_ApplyFactionLook( npc )

	foreach ( prop in clone file.lookProps )
	{
		if ( IsValid( prop ) )
			MultiTeam_ApplyFactionLook( prop )
		else
			delete file.lookProps[ prop ]
	}
}
