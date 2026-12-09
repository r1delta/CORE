//=========================================================
// Achievements: the 88 achievements Titanfall had on Xbox One, with the names, descriptions and gamerscore of that list.
//
// Each one is a challenge with a single tier in one of the eChallengeCategory.ACHIEVEMENTS_* categories, so the challenge
// menu (opened from Personal Stats), tracking and the in-game completion popup work with them. The end of game summary
// leaves them out.
// Unlike a challenge an achievement does not count a linked stat: the server works its progress out from the player's
// persistent data (a stat, a sum of stats, an "ach_" variable...) and stores the result in achievements[ref].progress,
// which is all the client and the menus read. Stored progress only goes up, so an achievement is earned once.
//
// Earning one pays Black Market credits, lets the player pick its art as the lobby background, and is announced in the
// chat of everyone on the server. A player whose stats are already past a goal earns that achievement the next time the
// server looks (on connect and at the end of a match).
//=========================================================

const ACHIEVEMENT_COINS_PER_GAMERSCORE = 200
const ACHIEVEMENT_COINS_GEN_10 = 100000
const ACHIEVEMENT_MAX_ANNOUNCED_ON_CONNECT = 3		// more than this earned at once on connect get one private summary line

// The achievements' icons are their Xbox 360 tiles and their art is what they had on Xbox One: for each, one material per
// achievement named after it
const ACHIEVEMENT_ICON_FOLDER = "../ui/menu/achievement_icons/"
const ACHIEVEMENT_ART_FOLDER = "../ui/menu/achievement_art/"

const ACHIEVEMENT_MILES_TO_KM = 1.609344			// distance stats are stored in miles
const ACHIEVEMENT_INCHES_TO_METERS = 0.0254

const ACHIEVEMENT_SWAMPLAND_AIR_TIME = 60.0			// "It's Safer Here"
const ACHIEVEMENT_MATCH_PILOT_KILLS = 12			// "Faded", "Dirt Nap"
const ACHIEVEMENT_MATCH_TITAN_EXECUTIONS = 2		// "Executioner"
const ACHIEVEMENT_MATCH_TITAN_KILLS_AS_PILOT = 2	// "The Bigger They Are"
const ACHIEVEMENT_MATCH_PILOT_KILLS_AS_TITAN = 10	// "Easy Targets"

function main()
{
	Globalize( CreateAchievements )
	Globalize( GetAchievementArt )
	Globalize( GetAchievementLobbyBackground )

	file.achievements <- {}		// ref -> { name, source }
	file.order <- []			// refs in list order
	file.refsForStat <- {}		// "category/alias/weapon" -> refs to look at again when that stat changes

	// The maps with "Victor" and "Connoisseur" achievements, and the prefix of their "ach_" persistent variables
	file.mapVarPrefix <- {}
	file.mapVarPrefix[ "mp_swampland" ]		<- "ach_swampland"
	file.mapVarPrefix[ "mp_runoff" ]		<- "ach_runoff"
	file.mapVarPrefix[ "mp_wargames" ]		<- "ach_wargames"
	file.mapVarPrefix[ "mp_haven" ]			<- "dlc2achievement.ach_haven"
	file.mapVarPrefix[ "mp_switchback" ]	<- "dlc2achievement.ach_export"
	file.mapVarPrefix[ "mp_harmony_mines" ]	<- "dlc2achievement.ach_digsite"
	file.mapVarPrefix[ "mp_backwater" ]		<- "dlc3achievement.ach_backwater"
	file.mapVarPrefix[ "mp_sandtrap" ]		<- "dlc3achievement.ach_sandtrap"
	file.mapVarPrefix[ "mp_zone_18" ]		<- "dlc3achievement.ach_zone18"

	// "Played every game mode on <map>" means these, like GetAllModesAndMapsCompleteData
	file.connoisseurModes <- [ "tdm", "cp", "at", "ctf", "lts" ]

	file.cheatsUsed <- false	// sv_cheats was on at some point of this map

	if ( IsServer() )
	{
		Globalize( AchievementsEarnable )
		Globalize( Achievements_InitPlayer )
		Globalize( Achievements_Update )
		Globalize( Achievements_Check )
		Globalize( Achievements_OnStatChanged )
		Globalize( Achievements_OnKill )
		Globalize( Achievements_OnMatchEnd )
		Globalize( Achievements_OnCoinsEarned )
		Globalize( Achievements_OnBurnCardsEarned )
		Globalize( Achievements_OnBurnCardUsed )
		Globalize( Achievements_OnBlackMarketPurchase )
	}
}

//---------------------------------------------------------
// Definitions (server, client and UI)
//---------------------------------------------------------

// source says where the progress comes from, see GetAchievementProgressNow
function AddAchievement( ref, name, desc, gamerscore, goal, source, progressDecimal = false )
{
	Assert( PersistenceEnumValueIsValid( "achievement", ref ), "Achievement " + ref + " is not in the achievement persistence enum" )
	Assert( !( ref in file.achievements ) )

	AddChallenge( ref, name, desc, ACHIEVEMENT_ICON_FOLDER + ref, null, progressDecimal )
	SetChallengeTiers( [ goal ] )

	local data = level.challengeData[ ref ]
	data.coinReward <- ( ref == "ach_gen_10" ) ? ACHIEVEMENT_COINS_GEN_10 : gamerscore * ACHIEVEMENT_COINS_PER_GAMERSCORE
	// Not a stat: AddChallenge wants every challenge to have a link, and no stat update matches this one
	data.linkedStat = { category = "achievement", alias = ref, weapon = null }

	file.achievements[ ref ] <- { name = name, source = source }
	file.order.append( ref )

	if ( "stat" in source )
		AddAchievementStatTrigger( ref, source.stat )
	if ( "stats" in source )
	{
		foreach ( stat in source.stats )
			AddAchievementStatTrigger( ref, stat )
	}
}

function GetAchievementStatKey( category, alias, weapon )
{
	return category + "/" + alias + "/" + ( weapon == null ? "" : weapon )
}

function AddAchievementStatTrigger( ref, stat )
{
	local weapon = stat.len() > 2 ? stat[2] : null
	if ( IsServer() )
		Assert( IsValidStat( stat[0], stat[1], weapon ), "Achievement " + ref + " uses the invalid stat " + stat[1] )

	local key = GetAchievementStatKey( stat[0], stat[1], weapon )
	if ( !( key in file.refsForStat ) )
		file.refsForStat[ key ] <- []
	file.refsForStat[ key ].append( ref )
}

// "<Map> Victor" and "<Map> Connoisseur"
function AddMapAchievements( mapName, victorRef, victorName, victorDesc, connoisseurRef, connoisseurName, connoisseurDesc )
{
	AddAchievement( victorRef, victorName, victorDesc, 5, 1, { mapWon = mapName } )
	AddAchievement( connoisseurRef, connoisseurName, connoisseurDesc, 10, file.connoisseurModes.len(), { mapModes = mapName } )
}

function CreateAchievements()
{
	SetChallengeCategory( eChallengeCategory.ACHIEVEMENTS, "#ACHIEVEMENTS", "", null, [
		eChallengeCategory.ACHIEVEMENTS_BASE,
		eChallengeCategory.ACHIEVEMENTS_EXPEDITION,
		eChallengeCategory.ACHIEVEMENTS_FRONTIERS_EDGE,
		eChallengeCategory.ACHIEVEMENTS_IMC_RISING,
		eChallengeCategory.ACHIEVEMENTS_UPDATE_8,
	] )

	//---------------------------------------------------------
	// Titanfall
	//---------------------------------------------------------
	SetChallengeCategory( eChallengeCategory.ACHIEVEMENTS_BASE, "#ACHIEVEMENTS_BASE" )

	AddAchievement( "ach_best_in_class", "Best in Class", "Finished as the top player on your team once", 25, 1,
		{ stat = [ "game_stats", "mvp_total" ] } )
	AddAchievement( "ach_all_charged_up", "All charged up", "Killed 5 enemies with one Arc Cannon shot", 25, 1,
		{ pvar = "ach_multikillArcRifle" } )
	AddAchievement( "ach_pull", "Pull!", "Killed 10 ejecting Pilots", 25, 10,
		{ stat = [ "kills_stats", "ejectingPilots" ] } )
	AddAchievement( "ach_pull_harder", "Pull Harder!", "Killed an ejecting Pilot with the Plasma Railgun", 25, 1,
		{ stat = [ "weapon_kill_stats", "ejecting_pilots", "mp_titanweapon_sniper" ] } )
	AddAchievement( "ach_all_the_cards", "All The Cards", "Earned 500 burn cards", 25, 500,
		{ stat = [ "misc_stats", "burnCardsEarned" ] } )
	AddAchievement( "ach_my_robot_army", "My Robot Army", "Hacked 20 Spectres using the Data Knife", 20, 20,
		{ stat = [ "misc_stats", "spectreLeeches" ] } )
	AddAchievement( "ach_refuge", "Refuge", "Survived an evacuation", 50, 1,
		{ stat = [ "misc_stats", "evacsSurvived" ] } )
	AddAchievement( "ach_i_like_a_challenge", "I Like A Challenge", "Completed all challenges for a single weapon", 50, 1,
		{ func = "WeaponChallenges" } )
	AddAchievement( "ach_imc_pilot", "IMC Pilot", "Completed the IMC campaign", 50, 9,
		{ count = "campaignMapFinishedIMC" } )
	AddAchievement( "ach_militia_pilot", "Militia Pilot", "Completed the Militia campaign", 50, 9,
		{ count = "campaignMapFinishedMCOR" } )
	AddAchievement( "ach_my_generation", "My Generation", "Became a second generation Pilot", 50, 2,
		{ func = "Generation" } )
	AddAchievement( "ach_imc_elite_pilot", "IMC Elite Pilot", "Won every Campaign level as an IMC pilot", 25, 9,
		{ count = "campaignMapWonIMC" } )
	AddAchievement( "ach_militia_elite_pilot", "Militia Elite Pilot", "Won every Campaign level as a Militia pilot", 25, 9,
		{ count = "campaignMapWonMCOR" } )
	AddAchievement( "ach_death_from_above", "Death From Above", "Killed 5 enemies by dropping a titan on them", 25, 5,
		{ stat = [ "kills_stats", "titanFallKill" ] } )
	AddAchievement( "ach_build_yourself", "Build Yourself", "Created a custom pilot loadout", 15, 1,
		{ pvar = "ach_createPilotLoadout" } )
	AddAchievement( "ach_customize_your_ride", "Customize Your Ride", "Created a custom titan loadout", 15, 1,
		{ pvar = "ach_createTitanLoadout" } )
	AddAchievement( "ach_halfway_there", "Halfway There", "Reached level 25", 25, 25,
		{ func = "Level" } )
	AddAchievement( "ach_maxed_out", "Maxed Out", "Reached level 50", 50, MAX_LEVEL,
		{ func = "Level" } )
	AddAchievement( "ach_flag_runner", "Flag Runner", "Won 50 Capture The Flag matches", 25, 50,
		{ stat = [ "game_stats", "mode_won_ctf" ] } )
	AddAchievement( "ach_i_wore_em_down", "I Wore 'Em Down", "Won 50 Attrition matches", 25, 50,
		{ stat = [ "game_stats", "mode_won_at" ] } )
	AddAchievement( "ach_pilot_hunter", "Pilot Hunter", "Won 50 Pilot Hunter matches", 25, 50,
		{ stat = [ "game_stats", "mode_won_tdm" ] } )
	AddAchievement( "ach_captured_everything", "Captured Everything", "Won 50 Hardpoint matches", 25, 50,
		{ stat = [ "game_stats", "mode_won_cp" ] } )
	AddAchievement( "ach_i_stand_alone", "I Stand Alone", "Won 50 Last Titan Standing matches", 25, 50,
		{ stat = [ "game_stats", "mode_won_lts" ] } )
	AddAchievement( "ach_ive_seen_it_all", "I've Seen It All", "Played every gameplay mode on every map", 25, 75,
		{ func = "AllModesAllMaps" } )
	AddAchievement( "ach_ride_em_cowboy", "Ride 'Em Cowboy", "Rodeo-killed a Titan", 25, 1,
		{ stat = [ "kills_stats", "rodeo_total" ] } )
	AddAchievement( "ach_like_a_vacation", "Like A Vacation", "Completed training", 25, 1,
		{ pvar = "ach_completedTraining" } )
	AddAchievement( "ach_look_around", "Look Around", "Snapped the necks of 10 Pilots", 10, 10,
		{ stat = [ "kills_stats", "pilotExecutePilot" ] } )
	AddAchievement( "ach_all_the_hardware", "All The Hardware", "Unlocked everything", 50, 1,
		{ pvar = "ach_unlockEverything" } )
	AddAchievement( "ach_vortex_volley", "Vortex Volley", "Caught a projectile shot from a vortex with your own vortex", 15, 1,
		{ pvar = "ach_vortexVolley" } )
	AddAchievement( "ach_frequent_flyer", "Frequent Flyer", "Played 50 Campaign matches", 50, 50,
		{ stat = [ "game_stats", "game_completed_total_campaign" ] } )
	AddAchievement( "ach_i_killed_them_all", "I Killed Them All", "Killed all pilots during the evacuation single-handedly", 25, 1,
		{ pvar = "ach_killedAllEvacPlayersSolo" } )
	AddAchievement( "ach_freerunner", "Freerunner", "Wallran for 5 kilometers", 25, 5,
		{ stat = [ "distance_stats", "wallrunning" ], scale = ACHIEVEMENT_MILES_TO_KM }, true )
	AddAchievement( "ach_gen_10", "Gen 10", "Reached the highest Pilot generation", 0, MAX_GEN + 1,
		{ func = "Generation" } )
	AddAchievement( "ach_superior_in_every_way", "Superior In Every Way", "Killed 1000 AI soldiers", 25, 1000,
		{ stats = [ [ "kills_stats", "grunts" ], [ "kills_stats", "spectres" ] ] } )
	AddAchievement( "ach_titanfall", "Titanfall", "Called in your Titan 25 times", 25, 25,
		{ stat = [ "misc_stats", "titanFalls" ] } )

	//---------------------------------------------------------
	// Expedition
	//---------------------------------------------------------
	SetChallengeCategory( eChallengeCategory.ACHIEVEMENTS_EXPEDITION, "#ACHIEVEMENTS_EXPEDITION" )

	AddMapAchievements( "mp_swampland",
		"ach_swampland_victor", "Swampland Victor", "Won a match on Swampland",
		"ach_swampland_connoisseur", "Swampland Connoisseur", "Played every game mode on Swampland" )
	AddAchievement( "ach_its_safer_here", "It's Safer Here", "Didn't touch the ground for 60 seconds on Swampland", 20, 1,
		{ pvar = "ach_swamplandDontTouchGround" } )
	AddAchievement( "ach_tree_runner", "Tree Runner", "Was airborne for 500 Meters on Swampland", 30, 500,
		{ pvar = "ach_swamplandAirborne" }, true )

	AddMapAchievements( "mp_runoff",
		"ach_runoff_victor", "Runoff Victor", "Won a match on Runoff",
		"ach_runoff_connoisseur", "Runoff Connoisseur", "Played every game mode on Runoff" )
	AddAchievement( "ach_side_pipe", "Side Pipe", "Killed 25 enemies while wall running on Runoff", 20, 25,
		{ pvar = "ach_runoffEnemiesKilledWallrunning" } )
	AddAchievement( "ach_blood_water", "Blood Water", "Killed 200 enemies on Runoff", 30, 200,
		{ pvar = "ach_runoffEnemiesKilled" } )

	AddMapAchievements( "mp_wargames",
		"ach_wargames_victor", "War Games Victor", "Won a match on War Games",
		"ach_wargames_connoisseur", "War Games Connoisseur", "Played every game mode on War Games" )
	AddAchievement( "ach_faded", "Faded", "Killed 12 Pilots in a single match on War Games", 20, ACHIEVEMENT_MATCH_PILOT_KILLS,
		{ pvar = "ach_wargamesPilotKillsSingleMatch" } )
	AddAchievement( "ach_super_faded", "Super Faded", "Killed 100 Pilots on War Games", 35, 100,
		{ pvar = "ach_wargamesPilotsKilled" } )

	//---------------------------------------------------------
	// Frontier's Edge
	//---------------------------------------------------------
	SetChallengeCategory( eChallengeCategory.ACHIEVEMENTS_FRONTIERS_EDGE, "#ACHIEVEMENTS_FRONTIERS_EDGE" )

	AddMapAchievements( "mp_haven",
		"ach_haven_victor", "Haven Victor", "Won a match on Haven",
		"ach_haven_connoisseur", "Haven Connoisseur", "Played every game mode on Haven" )
	AddAchievement( "ach_executioner", "Executioner", "Executed 2 titans in a single match on Haven", 20, 1,
		{ pvar = "dlc2achievement.ach_havenTitansExecuted" } )
	AddAchievement( "ach_overkill", "Overkill", "Killed 15 titans while you had a Titan Burncard active on Haven", 30, 15,
		{ pvar = "dlc2achievement.ach_havenTitansKilledWhileBCActive" } )

	AddMapAchievements( "mp_switchback",
		"ach_export_victor", "Export Victor", "Won a match on Export",
		"ach_export_connoisseur", "Export Connoisseur", "Played every game mode on Export" )
	AddAchievement( "ach_its_a_trap", "It's a Trap!", "Killed an enemy with the trap on Export", 20, 1,
		{ stat = [ "kills_stats", "exportTrapKills" ] } )
	AddAchievement( "ach_hidden_export", "Hidden Export", "Killed 25 enemies while cloaked on Export", 30, 25,
		{ pvar = "dlc2achievement.ach_exportKillsWhileCloaked" } )

	AddMapAchievements( "mp_harmony_mines",
		"ach_digsite_victor", "Dig Site Victor", "Won a match on Dig Site",
		"ach_digsite_connoisseur", "Dig Site Connoisseur", "Played every game mode on Dig Site" )
	AddAchievement( "ach_dirt_nap", "Dirt Nap", "Killed 12 pilots in a single match on Dig Site", 20, 1,
		{ pvar = "dlc2achievement.ach_digsitePilotKillsSingleMatch" } )
	AddAchievement( "ach_gravesite", "Gravesite", "Killed 50 Pilots on Dig Site", 35, 50,
		{ pvar = "dlc2achievement.ach_digsitePilotKills" } )

	//---------------------------------------------------------
	// IMC Rising
	//---------------------------------------------------------
	SetChallengeCategory( eChallengeCategory.ACHIEVEMENTS_IMC_RISING, "#ACHIEVEMENTS_IMC_RISING" )

	AddMapAchievements( "mp_backwater",
		"ach_backwater_victor", "Backwater Victor", "Won a match on Backwater",
		"ach_backwater_connoisseur", "Backwater Connoisseur", "Played every game mode on Backwater" )
	AddAchievement( "ach_rejected", "Rejected!", "Killed an enemy with AMPed vortex shield deflection on Backwater", 20, 1,
		{ pvar = "dlc3achievement.ach_backwaterAmpedVortexKills" } )
	AddAchievement( "ach_predator", "Predator", "Melee killed 15 enemies while cloaked on Backwater", 30, 15,
		{ pvar = "dlc3achievement.ach_backwaterMeleeCloakKills" } )

	AddMapAchievements( "mp_sandtrap",
		"ach_sandtrap_victor", "Sand Trap Victor", "Won a match on Sand Trap",
		"ach_sandtrap_connoisseur", "Sand Trap Connoisseur", "Played every game mode on Sand Trap" )
	AddAchievement( "ach_cold_desert", "Cold Desert", "Killed 10 Pilots while Active Radar Pulse was active on Sandtrap", 20, 10,
		{ pvar = "dlc3achievement.ach_sandtrapActiveRadarKills" } )
	AddAchievement( "ach_the_bigger_they_are", "The Bigger They Are", "Killed 2 Titans as a Pilot in a single match on Sandtrap", 30, 1,
		{ pvar = "dlc3achievement.ach_sandtrap2TitanKillsAsPilot" } )

	AddMapAchievements( "mp_zone_18",
		"ach_zone18_victor", "Zone 18 Victor", "Won a match on Zone 18",
		"ach_zone18_connoisseur", "Zone 18 Connoisseur", "Played every game mode on Zone 18" )
	AddAchievement( "ach_swift_justice", "Swift Justice", "Killed 10 Pilots while stim was active on Zone 18", 20, 10,
		{ pvar = "dlc3achievement.ach_zone18StimPilotKills" } )
	AddAchievement( "ach_easy_targets", "Easy Targets", "Killed 10 Pilots as a Titan in a single match on Zone 18", 35, 1,
		{ pvar = "dlc3achievement.ach_zone18PilotKillsAsTitan" } )

	//---------------------------------------------------------
	// Game Update 8
	//---------------------------------------------------------
	SetChallengeCategory( eChallengeCategory.ACHIEVEMENTS_UPDATE_8, "#ACHIEVEMENTS_UPDATE_8" )

	AddAchievement( "ach_high_roller", "High Roller", "Earned 500,000 Black Market Credits", 50, 500000,
		{ pvar = "cu8achievement.ach_blackMarketCreditsEarned" } )
	AddAchievement( "ach_big_spender", "Big Spender", "Purchased 100 items from the Black Market", 20, 100,
		{ pvar = "blackMarketItemsBought" } )
	AddAchievement( "ach_ill_take_cash", "I'll Take Cash", "Discarded 100 Burncards in exchange for Black Market Credits", 10, 100,
		{ pvar = "cu8achievement.ach_burncardsDiscarded" } )
	AddAchievement( "ach_the_voices_are_in_my_head", "The Voices Are in My Head", "Purchased all Titan OS Voice Packs", 10, PersistenceGetEnumCount( "titanOS" ),
		{ pvar = "cu8achievement.ach_titanVoicePacksUnlocked" } )
	AddAchievement( "ach_all_day_every_day", "All Day Every Day", "Completed 100 Daily Challenges", 40, 100,
		{ stat = [ "misc_stats", "dailyChallengesCompleted" ] } )
	AddAchievement( "ach_for_we_are_today", "For We Are Today", "Completed all Daily Challenges for a day", 10, 1,
		{ pvar = "cu8achievement.ach_allDailyChallengesForDay" } )
	AddAchievement( "ach_twos_good_but_i_want_three", "Two's Good, but I Want Three", "Earned at least 2 stars on 15 different maps in Frontier Defense", 30, 15,
		{ pvar = "cu8achievement.ach_twoStarCoopMaps" } )
	AddAchievement( "ach_ive_got_a_name_for_that_one", "I've Got a Name for That One", "Renamed a custom loadout", 10, 1,
		{ pvar = "cu8achievement.ach_renamedCustomLoadout" } )
	AddAchievement( "ach_thats_quite_a_collection", "That's Quite a Collection", "Unlocked 50 Titan Insignias", 40, 50,
		{ pvar = "cu8achievement.ach_titanInsigniasUnlocked" } )
	AddAchievement( "ach_i_could_get_used_to_this", "I Could Get Used to This", "Used 5 Titan Burncards", 10, 5,
		{ pvar = "cu8achievement.ach_titanBurnCardsUsed" } )
	AddAchievement( "ach_stars_shine_brightest", "Stars Shine Brightest", "Earned 3 stars for a single map and mode", 10, 1,
		{ pvar = "cu8achievement.ach_threeStarsAwarded" } )
	AddAchievement( "ach_in_the_darkest_of_night", "In the Darkest of Night", "Earned a total of 50 Stars", 50, 50,
		{ pvar = "cu8achievement.ach_totalStarsEarned" } )
	AddAchievement( "ach_hitting_my_stride", "Hitting My Stride", "Got a 5 game winstreak", 20, 5,
		{ pvar = "highestWinStreakEver" } )
	AddAchievement( "ach_im_on_fire", "I'm on Fire", "Got a 10 game winstreak", 30, 10,
		{ pvar = "highestWinStreakEver" } )
	AddAchievement( "ach_going_pro", "Going Pro", "Played a ranked match", 10, 1,
		{ pvar = "cu8achievement.ach_rankedGamesPlayed" } )
	AddAchievement( "ach_stay_gold", "Stay Gold", "Earned 50 Battlemarks in Ranked Play", 50, 50,
		{ pvar = "cu8achievement.ach_battlemarksEarned" } )
	AddAchievement( "ach_too_legit_to_quit", "Too Legit to Quit", "Earned Gen 10 without using a Forged Certification on a regen challenge", 0, 1,
		{ pvar = "cu8achievement.ach_reachedGen10NoForgedCert" } )

	Assert( file.order.len() == PersistenceGetEnumCount( "achievement" ) )
}

// The picture the achievement's details show in the menu
function GetAchievementArt( ref )
{
	// The achievements of Game Update 8 had one picture between them
	if ( GetChallengeCategory( ref ) == eChallengeCategory.ACHIEVEMENTS_UPDATE_8 )
		return ACHIEVEMENT_ART_FOLDER + "game_update_8"

	return ACHIEVEMENT_ART_FOLDER + ref
}

// The same picture made into a lobby background, for a player who picked it. The menus that blur the lobby background
// add "_blur" to this, as they do to the stock backgrounds.
function GetAchievementLobbyBackground( ref )
{
	return GetAchievementArt( ref ) + "_back"
}

//---------------------------------------------------------
// Progress (server)
//---------------------------------------------------------

// A persistent variable as a number; a bool counts 1
function GetAchievementVar( player, key )
{
	local value = player.GetPersistentVar( key )
	if ( value == null )
		return 0
	if ( typeof value == "bool" )
		return value ? 1 : 0
	return value
}

function GetAchievementStat( player, stat )
{
	return GetAchievementVar( player, GetPersistentStatVar( stat[0], stat[1], stat.len() > 2 ? stat[2] : null ) )
}

// How many of the given modes the player has finished a match of on the map
function GetModesPlayedOnMap( player, mapName, modes )
{
	local played = 0
	foreach ( mode in modes )
	{
		if ( GetAchievementVar( player, "mapStats[" + mapName + "].gamesCompleted[" + mode + "]" ) > 0 )
			played++
	}
	return played
}

function HasWonOnMap( player, mapName )
{
	if ( GetAchievementVar( player, file.mapVarPrefix[ mapName ] + "Won" ) > 0 )
		return true

	// Wins from before the variable was written
	local modeCount = PersistenceGetEnumCount( "gameModes" )
	for ( local i = 0; i < modeCount; i++ )
	{
		if ( GetAchievementVar( player, "mapStats[" + mapName + "].gamesWon[" + i + "]" ) > 0 )
			return true
	}
	return false
}

// True when every challenge of some weapon is complete
function HasCompletedAWeaponsChallenges( player )
{
	if ( !( "challengeProgress" in player.s ) )
		return false

	foreach ( weaponRef, refs in level.challengeRefsForWeapon )
	{
		local challenges = 0
		local complete = 0
		foreach ( ref in refs )
		{
			if ( IsDailyChallenge( ref ) )
				continue

			challenges++
			if ( IsChallengeComplete( ref, player ) )
				complete++
		}

		if ( challenges > 0 && complete == challenges )
			return true
	}
	return false
}

// The progress the player's data says the achievement has, not capped at its goal
function GetAchievementProgressNow( player, ref )
{
	local source = file.achievements[ ref ].source
	local progress = 0

	if ( "stat" in source )
	{
		progress = GetAchievementStat( player, source.stat )
	}
	else if ( "stats" in source )
	{
		foreach ( stat in source.stats )
			progress += GetAchievementStat( player, stat )
	}
	else if ( "pvar" in source )
	{
		progress = GetAchievementVar( player, source.pvar )
	}
	else if ( "count" in source )
	{
		local size = PersistenceGetArrayCount( source.count )
		for ( local i = 0; i < size; i++ )
		{
			if ( GetAchievementVar( player, source.count + "[" + i + "]" ) > 0 )
				progress++
		}
	}
	else if ( "mapWon" in source )
	{
		progress = HasWonOnMap( player, source.mapWon ) ? 1 : 0
	}
	else if ( "mapModes" in source )
	{
		progress = GetModesPlayedOnMap( player, source.mapModes, file.connoisseurModes )
	}
	else
	{
		switch ( source.func )
		{
			case "Generation":
				progress = player.GetGen() + 1
				break

			case "Level":
				// The level starts over with every generation
				progress = player.GetGen() > 0 ? MAX_LEVEL : GetLevel( player )
				break

			case "AllModesAllMaps":
				progress = GetAllModesAndMapsCompleteData( player ).progress
				break

			case "WeaponChallenges":
				progress = HasCompletedAWeaponsChallenges( player ) ? 1 : 0
				break

			default:
				Assert( 0, "Unknown achievement progress function " + source.func )
		}
	}

	if ( "scale" in source )
		progress *= source.scale

	return progress
}

function GetAchievementProgressVar( ref )
{
	return "achievements[" + ref + "].progress"
}

// Stores the achievement's progress when it went up. Returns true when that completed it; the caller rewards and
// announces. showPopup: the client may show its "Achievement Unlocked!" popup for it.
function UpdateAchievementProgress( player, ref, showPopup )
{
	local goal = level.challengeData[ ref ].totalNumToComplete
	local stored = player.GetPersistentVar( GetAchievementProgressVar( ref ) )
	if ( stored >= goal )
		return false

	local progress = min( GetAchievementProgressNow( player, ref ), goal )
	if ( progress <= stored )
		return false

	player.SetPersistentVar( GetAchievementProgressVar( ref ), progress )

	if ( "challengeProgress" in player.s )
		UpdateLocalChallengeProgress( ref, player, null, progress )

	// A client in the lobby has no challenges
	if ( !IsLobby() )
		Remote.CallFunction_NonReplay( player, "ServerCallback_UpdateClientChallengeProgress", GetChallengeID( ref ), progress, showPopup )

	return progress >= goal
}

//---------------------------------------------------------
// Earning (server)
//---------------------------------------------------------

// Achievements, and Ranked Play (mp/_ranked.nut), count on a server without cheats only: once sv_cheats is on, nothing
// counts for the rest of the map.
function AchievementsEarnable()
{
	if ( !file.cheatsUsed && GetConVarBool( "sv_cheats" ) )
	{
		file.cheatsUsed = true
		printt( "sv_cheats is on: achievements and Ranked Play do not count on this map" )
	}

	return !file.cheatsUsed
}

function EntitiesDidLoad()
{
	if ( IsServer() )
		thread WatchCheats()
}

// sv_cheats can be turned on and off again between two achievements
function WatchCheats()
{
	while ( AchievementsEarnable() )
		wait 1.0
}

function GiveAchievementReward( player, ref )
{
	local coins = GetAchievementCoinReward( ref )
	if ( coins > 0 )
		AddCoins( player, coins, null )

	// Frees the tracking slot, like a completed daily challenge
	UntrackChallengeRef( player, ref )

	printt( "Achievement earned:", player.GetPlayerName(), ref, "+" + coins, "credits" )
	return coins
}

// "<name> has earned the achievement <achievement>", as other Source games print it: the name in the colour of the
// player's team as the reader sees it, the achievement in light green.
function AnnounceAchievement( player, ref )
{
	local esc = format( "%c", 27 )
	local ffa = IsFFABased()
	local text = esc + "[0m has earned the achievement " + esc + "[38;2;157;194;80m" + file.achievements[ ref ].name

	foreach ( reader in GetPlayerArray() )
	{
		if ( !IsValid( reader ) || reader.IsBot() )
			continue

		local friendly = reader == player || ( !ffa && reader.GetTeam() == player.GetTeam() )
		SendChatMsg( reader, 0, esc + ( friendly ? "[111m" : "[112m" ) + player.GetPlayerName() + text )
	}
}

// Looks at one achievement again; call it after changing what the achievement is made of
function Achievements_Check( player, ref )
{
	if ( !IsValid( player ) || !player.IsPlayer() || player.IsBot() )
		return

	if ( !AchievementsEarnable() )
		return

	if ( !UpdateAchievementProgress( player, ref, true ) )
		return

	GiveAchievementReward( player, ref )
	AnnounceAchievement( player, ref )
}

// Looks at every achievement again. onConnect: the player just connected, so there are no popups, and a long list of
// achievements earned before now is summed up for the player alone.
function Achievements_Update( player, onConnect = false )
{
	if ( !IsValid( player ) || !player.IsPlayer() || player.IsBot() )
		return

	if ( !AchievementsEarnable() )
		return

	// Counters that are worked out from other data
	UpdateUnlockCounts( player )
	CheckMapStarAchievements( player )
	if ( "challengeProgress" in player.s )
		CheckDailyChallengeAchievement( player )

	local earned = []
	local coins = 0
	foreach ( ref in file.order )
	{
		if ( !UpdateAchievementProgress( player, ref, !onConnect ) )
			continue

		coins += GiveAchievementReward( player, ref )
		earned.append( ref )
	}

	if ( onConnect && earned.len() > ACHIEVEMENT_MAX_ANNOUNCED_ON_CONNECT )
	{
		local esc = format( "%c", 27 )
		SendChatMsg( player, 0, "You have earned " + esc + "[38;2;157;194;80m" + earned.len() + " achievements" + esc + "[0m for what you had already done: +" + coins + " Black Market credits. See Personal Stats > Achievements." )
		return
	}

	foreach ( ref in earned )
		AnnounceAchievement( player, ref )
}

function Achievements_InitPlayer( player )
{
	if ( player.IsBot() )
		return

	player.EndSignal( "Disconnected" )

	// Until the player's persistent data has arrived every read is a default
	while ( !IsPersistentDataReady( player ) )
		wait 0.1

	// InitPersistentDataNow waits for the same thing and updates old data
	wait 0.5

	Achievements_Update( player, true )

	if ( !IsLobby() && GetMapName() == "mp_swampland" )
		thread SwamplandAirThink( player )
}

function Achievements_OnStatChanged( player, category, alias, weapon )
{
	// Some stat updates pass a weapon entity; those are not stats achievements read
	if ( weapon != null && typeof weapon != "string" )
		return

	local key = GetAchievementStatKey( category, alias, weapon )
	if ( !( key in file.refsForStat ) )
		return

	foreach ( ref in file.refsForStat[ key ] )
		Achievements_Check( player, ref )
}

//---------------------------------------------------------
// Things nothing else counts (server)
//---------------------------------------------------------

function AddToAchievementVar( player, key, amount )
{
	if ( AchievementsEarnable() )
		player.SetPersistentVar( key, GetAchievementVar( player, key ) + amount )
}

function Achievements_OnCoinsEarned( player, coins )
{
	if ( coins <= 0 )
		return

	AddToAchievementVar( player, "cu8achievement.ach_blackMarketCreditsEarned", coins )
	Achievements_Check( player, "ach_high_roller" )
}

function Achievements_OnBurnCardsEarned( player, cards )
{
	AddToAchievementVar( player, "miscStats.burnCardsEarned", cards )
	Achievements_Check( player, "ach_all_the_cards" )
}

// The Titan burn cards of Game Update 8: the amped Titan weapons, Titan Punch and Dash Capacity
function IsTitanBurnCard( cardRef )
{
	return cardRef.find( "bc_titan_" ) == 0 || cardRef == "bc_extra_dash"
}

function Achievements_OnBurnCardUsed( player, cardRef )
{
	if ( !IsTitanBurnCard( cardRef ) )
		return

	AddToAchievementVar( player, "cu8achievement.ach_titanBurnCardsUsed", 1 )
	Achievements_Check( player, "ach_i_could_get_used_to_this" )
}

function Achievements_OnBlackMarketPurchase( player )
{
	AddToAchievementVar( player, "blackMarketItemsBought", 1 )
	Achievements_Check( player, "ach_big_spender" )

	// A voice pack or an insignia may have been what was bought
	UpdateUnlockCounts( player )
	Achievements_Check( player, "ach_the_voices_are_in_my_head" )
	Achievements_Check( player, "ach_thats_quite_a_collection" )
}

// How many Titan voices and insignias the player has, for the achievements about them. A player who turned progression
// off has everything unlocked without having unlocked it: the counts stay what they were.
function UpdateUnlockCounts( player )
{
	if ( DevEverythingUnlocked() || IsPlayerEverythingUnlocked( player ) )
		return

	CheckTitanVoiceAchievement( player )
	CheckTitanDecalAchievement( player )
}

function Achievements_OnMatchEnd( player, isWinner )
{
	if ( !IsValid( player ) || player.IsBot() )
		return

	local mapName = GetMapName()
	if ( mapName in file.mapVarPrefix )
	{
		local prefix = file.mapVarPrefix[ mapName ]
		if ( isWinner && AchievementsEarnable() )
			player.SetPersistentVar( prefix + "Won", true )

		// The Titan insignias for playing every mode on the map read this one
		player.SetPersistentVar( prefix + "AllModes", GetModesPlayedOnMap( player, mapName, file.connoisseurModes ) )
	}

	Achievements_Update( player )
}

// Kills of this match that single-match achievements count
function GetAchievementMatchCounts( player )
{
	if ( !( "achievementMatchCounts" in player.s ) )
		player.s.achievementMatchCounts <- { pilotKills = 0, titanExecutions = 0, titanKillsAsPilot = 0, pilotKillsAsTitan = 0, evacVictims = {} }
	return player.s.achievementMatchCounts
}

function PlayerHasAmpedVortex( player )
{
	foreach ( weapon in player.GetOffhandWeapons() )
	{
		if ( IsValid( weapon ) && weapon.GetClassname() == "mp_titanweapon_vortex_shield" && weapon.HasMod( "burn_mod_titan_vortex_shield" ) )
			return true
	}
	return false
}

function PlayerHasTitanBurnCardActive( player )
{
	local cardRef = GetActiveBurnCard( player )
	return cardRef != null && IsTitanBurnCard( cardRef )
}

// "I Killed Them All": every pilot of the evacuating team is dead and this player killed each of them during the evacuation
function CheckKilledAllEvacPlayers( player, victim, counts )
{
	if ( GetGameState() != eGameState.Epilogue || !victim.IsPlayer() || victim.GetTeam() == player.GetTeam() )
		return

	counts.evacVictims[ victim ] <- true

	foreach ( enemy in GetPlayerArrayOfTeam( victim.GetTeam() ) )
	{
		if ( enemy == victim )
			continue
		if ( IsAlive( enemy ) || !( enemy in counts.evacVictims ) )
			return
	}

	player.SetPersistentVar( "ach_killedAllEvacPlayersSolo", true )
	Achievements_Check( player, "ach_i_killed_them_all" )
}

function Achievements_OnKill( victim, attacker, damageInfo )
{
	if ( !IsValid( victim ) || !IsValid( attacker ) || victim == attacker )
		return

	// A kill by the player's auto-Titan is the player's kill, but not one the player made in any particular state
	local player = attacker
	local byPlayer = true
	if ( attacker.IsNPC() )
	{
		if ( !attacker.IsTitan() || !IsPetTitan( attacker ) )
			return
		player = attacker.GetTitanSoul().GetBossPlayer()
		byPlayer = false
	}

	if ( !IsValid( player ) || !player.IsPlayer() || player.IsBot() )
		return
	if ( !victim.IsPlayer() && !victim.IsNPC() )
		return
	if ( !PlayerProgressionAllowed( player ) )
		return

	local counts = GetAchievementMatchCounts( player )
	local damageSource = damageInfo.GetDamageSourceIdentifier()
	local victimIsPilot = IsPilot( victim )
	local victimIsTitan = victim.IsTitan()

	if ( victimIsPilot )
		counts.pilotKills++

	CheckKilledAllEvacPlayers( player, victim, counts )

	switch ( GetMapName() )
	{
		case "mp_runoff":
			AddToAchievementVar( player, "ach_runoffEnemiesKilled", 1 )
			Achievements_Check( player, "ach_blood_water" )

			if ( byPlayer && player.IsWallRunning() )
			{
				AddToAchievementVar( player, "ach_runoffEnemiesKilledWallrunning", 1 )
				Achievements_Check( player, "ach_side_pipe" )
			}
			break

		case "mp_wargames":
			if ( !victimIsPilot )
				break

			AddToAchievementVar( player, "ach_wargamesPilotsKilled", 1 )
			Achievements_Check( player, "ach_super_faded" )

			if ( counts.pilotKills > GetAchievementVar( player, "ach_wargamesPilotKillsSingleMatch" ) )
			{
				player.SetPersistentVar( "ach_wargamesPilotKillsSingleMatch", counts.pilotKills )
				Achievements_Check( player, "ach_faded" )
			}
			break

		case "mp_haven":
			if ( !victimIsTitan )
				break

			if ( damageSource == eDamageSourceId.titan_execution && ++counts.titanExecutions == ACHIEVEMENT_MATCH_TITAN_EXECUTIONS )
			{
				player.SetPersistentVar( "dlc2achievement.ach_havenTitansExecuted", true )
				Achievements_Check( player, "ach_executioner" )
			}

			if ( PlayerHasTitanBurnCardActive( player ) )
			{
				AddToAchievementVar( player, "dlc2achievement.ach_havenTitansKilledWhileBCActive", 1 )
				Achievements_Check( player, "ach_overkill" )
			}
			break

		case "mp_switchback":
			if ( byPlayer && IsCloaked( player ) )
			{
				AddToAchievementVar( player, "dlc2achievement.ach_exportKillsWhileCloaked", 1 )
				Achievements_Check( player, "ach_hidden_export" )
			}
			break

		case "mp_harmony_mines":
			if ( !victimIsPilot )
				break

			AddToAchievementVar( player, "dlc2achievement.ach_digsitePilotKills", 1 )
			Achievements_Check( player, "ach_gravesite" )

			if ( counts.pilotKills == ACHIEVEMENT_MATCH_PILOT_KILLS )
			{
				player.SetPersistentVar( "dlc2achievement.ach_digsitePilotKillsSingleMatch", true )
				Achievements_Check( player, "ach_dirt_nap" )
			}
			break

		case "mp_backwater":
			if ( byPlayer && ( damageInfo.GetCustomDamageType() & DF_VORTEX_REFIRE ) && PlayerHasAmpedVortex( player ) )
			{
				AddToAchievementVar( player, "dlc3achievement.ach_backwaterAmpedVortexKills", 1 )
				Achievements_Check( player, "ach_rejected" )
			}

			if ( byPlayer && damageSource == eDamageSourceId.human_melee && IsCloaked( player ) )
			{
				AddToAchievementVar( player, "dlc3achievement.ach_backwaterMeleeCloakKills", 1 )
				Achievements_Check( player, "ach_predator" )
			}
			break

		case "mp_sandtrap":
			if ( byPlayer && victimIsPilot && ( player.GetCinematicEventFlags() & CE_FLAG_SONAR_ACTIVE ) )
			{
				AddToAchievementVar( player, "dlc3achievement.ach_sandtrapActiveRadarKills", 1 )
				Achievements_Check( player, "ach_cold_desert" )
			}

			if ( byPlayer && victimIsTitan && !player.IsTitan() && ++counts.titanKillsAsPilot == ACHIEVEMENT_MATCH_TITAN_KILLS_AS_PILOT )
			{
				player.SetPersistentVar( "dlc3achievement.ach_sandtrap2TitanKillsAsPilot", true )
				Achievements_Check( player, "ach_the_bigger_they_are" )
			}
			break

		case "mp_zone_18":
			if ( !victimIsPilot || !byPlayer )
				break

			if ( IsHealActive( player ) )
			{
				AddToAchievementVar( player, "dlc3achievement.ach_zone18StimPilotKills", 1 )
				Achievements_Check( player, "ach_swift_justice" )
			}

			if ( player.IsTitan() && ++counts.pilotKillsAsTitan == ACHIEVEMENT_MATCH_PILOT_KILLS_AS_TITAN )
			{
				player.SetPersistentVar( "dlc3achievement.ach_zone18PilotKillsAsTitan", true )
				Achievements_Check( player, "ach_easy_targets" )
			}
			break
	}
}

// Swampland: "It's Safer Here" (a pilot off the ground for 60 seconds in one go) and "Tree Runner" (500 meters covered
// off the ground, in total). Wallrunning, hanging and ziplines are off the ground; riding something (a dropship, a drop
// pod, a Titan's back) is not the pilot's own doing and does not count.
function SwamplandAirThink( player )
{
	player.EndSignal( "Disconnected" )

	local interval = 0.25
	local airStart = null
	local unsavedMeters = 0.0
	local ticks = 0

	for ( ;; )
	{
		wait interval
		ticks++

		local inAir = IsAlive( player ) && !player.IsTitan() && !player.IsOnGround() && player.GetParent() == null && PlayerProgressionAllowed( player )

		if ( inAir )
		{
			if ( airStart == null )
				airStart = Time()

			// From the speed and not from where the pilot was last: being put somewhere else is not distance covered
			unsavedMeters += player.GetVelocity().Length() * interval * ACHIEVEMENT_INCHES_TO_METERS

			if ( Time() - airStart >= ACHIEVEMENT_SWAMPLAND_AIR_TIME && GetAchievementVar( player, "ach_swamplandDontTouchGround" ) == 0 )
			{
				player.SetPersistentVar( "ach_swamplandDontTouchGround", true )
				Achievements_Check( player, "ach_its_safer_here" )
			}
		}
		else
		{
			airStart = null
		}

		// Save on landing, and every two seconds on a long run
		if ( unsavedMeters > 0 && ( !inAir || ticks % 8 == 0 ) )
		{
			AddToAchievementVar( player, "ach_swamplandAirborne", unsavedMeters )
			unsavedMeters = 0.0
			Achievements_Check( player, "ach_tree_runner" )
		}
	}
}
