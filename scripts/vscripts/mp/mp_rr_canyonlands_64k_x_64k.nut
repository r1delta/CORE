// Kings Canyon, converted from Apex Legends. The converted map is Apex's moved by (-3200, -1280, 0).
// _mapspawn.nut runs this file with IncludeScript, which calls no main(): Mp_Rr_Canyonlands_main() runs at the end of the
// file, as Mp_Mia_main() does in mp_mia.nut.

const KINGS_CANYON_SURVIVAL_TIME_LIMIT = 25			// minutes of Survival here, where the playlist's 15 are too short
const KINGS_CANYON_TITANFALL_CAUTION_COOLDOWN = 60.0	// seconds between two "Caution: Titanfall approaching battlefield"

function Mp_Rr_Canyonlands_main()
{
	// Survival's time limit here (GetTimeLimit_ForGameMode). The closing ring reaches its last size 5 minutes before it
	// (mp/_survival_ring.nut).
	level.mapSurvivalTimeLimit <- KINGS_CANYON_SURVIVAL_TIME_LIMIT

	// the Apex announcer's lines for a Titanfall
	level.titanfallAnnounceFunc <- KingsCanyon_AnnounceTitanfall
	level.kingsCanyonCautionTime <- 0.0

	// Pilot spawn points under the terrain, in rooms a player cannot get out of (mp/spawn.nut IsSpawnpointRemovedByMap).
	// Found on the live server: below the ground around them on every side and with solid world above.
	level.mapRemovedSpawnpoints <- [
		Vector( -768, -12858.7, 2740.03 ),
		Vector( 5248, -4434.05, 1940.03 ),
		Vector( 5632, -4434.05, 1940.03 ),
	]

	// Points of interest (mp/spawn.nut SetupPointsOfInterest): Apex's 17 hot zones, the info_survival_loot_hotzone script_refs
	// of Apex's mp_rr_canyonlands_64k_x_64k_script.ent in their order there, moved to the converted map's coordinates, with
	// their script_radius. Only 0, 1, 5, 7, 8 and 11 have pilot spawn points of the map; the others get some from spawn.nut.
	// startTeams: Survival starts two teams at the biggest (1, 4, 8, 9) before it starts a second team anywhere else
	// (Survival_AssignStartPOI in mp/_gamemode_survival).
	// crates, lifeCrates: Survival's crate points (mp/_gamemode_survival_item.nut SetPOICratePoints), 6 weapon crate points
	// per start team and a life crate point. They are Apex's info_survival_weapon_location points within 70% of the radius
	// (not the hover tanks'), on the floor below them where it has room for a crate and is inside the map: the weapon crate
	// points spread by farthest point selection from the one nearest the center, the life crate point the one nearest the
	// center at least 384 units from them.
	level.mapPointsOfInterest <- [
		{ center = Vector( 4768, -31498, 0 ), radius = 8500, // 0: Apex radius 3000, widened to take in the two groups of pilot spawn points west and east of it
			crates = [ Vector( 4541, -31392, 3284 ), Vector( 6516, -31428, 3260 ), Vector( 2720, -31456, 3288 ),
				Vector( 5518, -30186, 3004 ), Vector( 4151, -29968, 3004 ), Vector( 5471, -31221, 3004 ) ],
			lifeCrates = [ Vector( 5008, -31224, 3280 ) ] },
		{ center = Vector( -13511, -17476, 0 ), radius = 5500, startTeams = 2, // 1
			crates = [ Vector( -13290, -17638, 3681 ), Vector( -16961, -15871, 3112 ), Vector( -16269, -20159, 3125 ),
				Vector( -10533, -15057, 3125 ), Vector( -10478, -19693, 3139 ), Vector( -14638, -15750, 3681 ),
				Vector( -14411, -19236, 3125 ), Vector( -12350, -19303, 3119 ), Vector( -12440, -16149, 3111 ),
				Vector( -14730, -17176, 3115 ), Vector( -16014, -14867, 3129 ), Vector( -11083, -16147, 3124 ) ],
			lifeCrates = [ Vector( -13585, -17886, 3112 ) ] },
		{ center = Vector( -21251, -24496, 0 ), radius = 4000, // 2
			crates = [ Vector( -21592, -24732, 2653 ), Vector( -19035, -22850, 2949 ), Vector( -19150, -26043, 2623 ),
				Vector( -23219, -22548, 2979 ), Vector( -22208, -27021, 3188 ), Vector( -20539, -21845, 2944 ) ],
			lifeCrates = [ Vector( -20866, -24196, 2632 ) ] },
		{ center = Vector( 11900, -18646, 0 ), radius = 3000, // 3
			crates = [ Vector( 11078, -19020, 4016 ), Vector( 13810, -18593, 3649 ), Vector( 11016, -19261, 2216 ),
				Vector( 10538, -20035, 4016 ), Vector( 10158, -19349, 4017 ), Vector( 11133, -19565, 4016 ) ],
			lifeCrates = [ Vector( 13275, -18630, 3649 ) ] },
		{ center = Vector( 21500, -16458, 0 ), radius = 5500, startTeams = 2, // 4
			crates = [ Vector( 20864, -18188, 4672 ), Vector( 19168, -13972, 4444 ), Vector( 24074, -15118, 4865 ),
				Vector( 23648, -17844, 4865 ), Vector( 19360, -16340, 4444 ), Vector( 22028, -14024, 4736 ),
				Vector( 19200, -18404, 4444 ), Vector( 20671, -14502, 4736 ), Vector( 23784, -16524, 4661 ),
				Vector( 19280, -15420, 4536 ), Vector( 23506, -15754, 4669 ), Vector( 24032, -17268, 5224 ) ],
			lifeCrates = [ Vector( 21174, -14394, 4736 ) ] },
		{ center = Vector( 22024, -7294, 0 ), radius = 4000, // 5
			crates = [ Vector( 22474, -8898, 4325 ), Vector( 20680, -4850, 4338 ), Vector( 24360, -6036, 4336 ),
				Vector( 24368, -8580, 4336 ), Vector( 21688, -9534, 4336 ), Vector( 19894, -5486, 4327 ) ],
			lifeCrates = [ Vector( 21660, -8934, 4325 ) ] },
		{ center = Vector( 32328, -98, 0 ), radius = 5000, // 6
			crates = [ Vector( 31176, 314, 3080 ), Vector( 31731, 3066, 3008 ), Vector( 32433, 1481, 3088 ),
				Vector( 30922, -322, 3185 ), Vector( 32111, 1986, 3088 ), Vector( 32558, 1884, 3232 ) ],
			lifeCrates = [ Vector( 31147, 624, 3320 ) ] },
		{ center = Vector( 22784, 25234, 0 ), radius = 6000, // 7
			crates = [ Vector( 22514, 24704, 4208 ), Vector( 26725, 25002, 4144 ), Vector( 20595, 22075, 3848 ),
				Vector( 21976, 27656, 4258 ), Vector( 24465, 26605, 4034 ), Vector( 26229, 23058, 4144 ) ],
			lifeCrates = [ Vector( 22138, 24458, 4208 ) ] },
		{ center = Vector( 20812, 13482, 0 ), radius = 6800, startTeams = 2, // 8
			crates = [ Vector( 20297, 13484, 4482 ), Vector( 25407, 14414, 4276 ), Vector( 17172, 10678, 5023 ),
				Vector( 16705, 14878, 4604 ), Vector( 21234, 16720, 3934 ), Vector( 17148, 12800, 4604 ),
				Vector( 24016, 15744, 4276 ), Vector( 18866, 12474, 4356 ), Vector( 23997, 14143, 4280 ),
				Vector( 17756, 15764, 4456 ), Vector( 17808, 14397, 4592 ), Vector( 19301, 13614, 4356 ) ],
			lifeCrates = [ Vector( 19959, 13333, 4356 ) ] },
		{ center = Vector( 3472, 28390, 0 ), radius = 5500, startTeams = 2, // 9
			crates = [ Vector( 2648, 26704, 4676 ), Vector( 4540, 31438, 5088 ), Vector( 216, 29892, 4968 ),
				Vector( 6488, 29084, 4968 ), Vector( 5304, 26656, 4768 ), Vector( 2174, 31481, 5088 ),
				Vector( 3348, 30839, 5408 ), Vector( 1640, 26648, 4768 ), Vector( 4328, 26688, 4676 ),
				Vector( 6088, 29900, 5336 ), Vector( 760, 29084, 4968 ), Vector( 2998, 31246, 4768 ) ],
			lifeCrates = [ Vector( 5709, 29469, 4768 ) ] },
		{ center = Vector( -4428, 13362, 0 ), radius = 4500, // 10
			crates = [ Vector( -3896, 13421, 2594 ), Vector( -5073, 10400, 2517 ), Vector( -6841, 14421, 2450 ),
				Vector( -3243, 16255, 2445 ), Vector( -1300, 13214, 2696 ), Vector( -6784, 12801, 2446 ) ],
			lifeCrates = [ Vector( -4228, 14056, 2696 ) ] },
		{ center = Vector( -25904, 21690, 0 ), radius = 3500, // 11
			crates = [ Vector( -25484, 21728, 2502 ), Vector( -28216, 20987, 2212 ), Vector( -26392, 24009, 2210 ),
				Vector( -26417, 20090, 2216 ), Vector( -24543, 20134, 2336 ), Vector( -27260, 22514, 2212 ) ],
			lifeCrates = [ Vector( -25920, 21262, 2225 ) ] },
		{ center = Vector( -27788, 9078, 0 ), radius = 4000, // 12
			crates = [ Vector( -28111, 9799, 3028 ), Vector( -27832, 6361, 3284 ), Vector( -25536, 7987, 3300 ),
				Vector( -26788, 11492, 3300 ), Vector( -26808, 8897, 3028 ), Vector( -26687, 10189, 3308 ) ],
			lifeCrates = [ Vector( -26936, 9564, 3028 ) ] },
		{ center = Vector( -20784, 1578, 0 ), radius = 3300, // 13
			crates = [ Vector( -20120, 2002, 2872 ), Vector( -23018, 1750, 3257 ), Vector( -21570, 470, 3228 ),
				Vector( -19864, 287, 2863 ), Vector( -18522, 1948, 2911 ), Vector( -19188, 3230, 2986 ) ],
			lifeCrates = [ Vector( -19996, 1140, 2868 ) ] },
		{ center = Vector( -29688, -3354, 0 ), radius = 5500, // 14
			crates = [ Vector( -29151, -4875, 2754 ), Vector( -32207, -777, 2580 ), Vector( -26514, -1186, 3200 ),
				Vector( -28337, 164, 2520 ), Vector( -29276, -7126, 2520 ), Vector( -27360, -5808, 2520 ) ],
			lifeCrates = [ Vector( -29658, -6199, 2515 ) ] },
		{ center = Vector( 6228, -4310, 0 ), radius = 3500, // 15
			crates = [ Vector( 6355, -4261, 2964 ), Vector( 7581, -2271, 4265 ), Vector( 4577, -5964, 2824 ),
				Vector( 7842, -5889, 1985 ), Vector( 5150, -3142, 2992 ), Vector( 7681, -4283, 2643 ) ],
			lifeCrates = [ Vector( 6057, -4172, 2724 ) ] },
		{ center = Vector( -892, -12142, 0 ), radius = 2500, // 16
			crates = [ Vector( -867, -12062, 2760 ), Vector( -2507, -11502, 2760 ), Vector( 716, -12059, 2996 ),
				Vector( -3, -11177, 2996 ), Vector( -93, -12746, 2996 ), Vector( -1589, -12800, 2996 ) ],
			lifeCrates = [ Vector( -749, -12522, 2760 ) ] },
	]
}

// A Titan drops: a player's (mp/_replacement_titans.nut), or an AI Titan of Survival's Spectre team, which has no caller
// (mp/_gamemode_survival_ai_titan.nut). The player who called it in hears "Stand by for Titanfall" in place of Spyglass's or
// Sarah's line, and everyone else "Caution: Titanfall approaching battlefield", once a minute at most.
function KingsCanyon_AnnounceTitanfall( caller )
{
	if ( caller != null )
		EmitSoundOnEntityOnlyToPlayer( caller, caller, "R1D_KC_Announcer_StandByForTitanfall" )

	if ( Time() < level.kingsCanyonCautionTime )
		return
	level.kingsCanyonCautionTime = Time() + KINGS_CANYON_TITANFALL_CAUTION_COOLDOWN

	foreach ( player in GetPlayerArray() )
	{
		if ( player != caller )
			EmitSoundOnEntityOnlyToPlayer( player, player, "R1D_KC_Announcer_TitanfallApproaching" )
	}
}

Mp_Rr_Canyonlands_main()
