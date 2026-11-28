// Survival crate points for the maps Titanfall Online had none for (its own, for Nexus and Swampland, are in
// mp/_gamemode_survival_item.nut). Written by tools/port-work/survival/crate_points.py from the AI nodes of each
// map: do not edit by hand, run the tool again. Every map has 24 weapon crate points, four groups of six by
// direction from the middle of the map, and 12 life crate points. Included by mp/_gamemode_survival_item.nut.

// map name -> function that returns { items = [ 24 points ], life = [ 12 points ] }
level.survivalCratePoints <- {}

function SurvivalCratePoints_mp_airbase()
{
	return {
		items = [
			Vector( -2821, -386, 96 ),
			Vector( -2682, -1534, 96 ),
			Vector( -3117, -2653, 96 ),
			Vector( -3071, -3801, 96 ),
			Vector( -1872, -2975, 96 ),
			Vector( -561, -3791, 96 ),
			Vector( -594, -2457, 96 ),
			Vector( 281, -3810, 96 ),
			Vector( -951, -691, 170 ),
			Vector( 226, -1405, 587 ),
			Vector( 1593, -1600, 584 ),
			Vector( 1229, -1153, 96 ),
			Vector( 1529, -244, 584 ),
			Vector( 63, 87, 592 ),
			Vector( 372, 1047, 96 ),
			Vector( 1539, 2672, 1 ),
			Vector( 82, 2935, 104 ),
			Vector( -1308, 2027, 96 ),
			Vector( -2140, 2799, 224 ),
			Vector( -2243, 1257, 96 ),
			Vector( -3648, 2588, 92 ),
			Vector( -4600, 3096, 101 ),
			Vector( -3356, 889, 96 ),
			Vector( -4720, 1495, 99 )
		]
		life = [
			Vector( -604, -1033, 170 ),
			Vector( -4568, 2194, 96 ),
			Vector( -2763, -3069, 96 ),
			Vector( 1329, 3032, -4 ),
			Vector( 134, -3806, 340 ),
			Vector( -1358, 2588, 96 ),
			Vector( 1104, -292, 592 ),
			Vector( -2654, 655, 97 ),
			Vector( -2732, -1076, 96 ),
			Vector( 28, 1304, 90 ),
			Vector( -1023, -2791, 96 ),
			Vector( 1102, -2057, 584 )
		]
	}
}
level.survivalCratePoints[ "mp_airbase" ] <- SurvivalCratePoints_mp_airbase

function SurvivalCratePoints_mp_angel_city()
{
	return {
		items = [
			Vector( -1492, 1096, 148 ),
			Vector( -2725, 569, 176 ),
			Vector( -4044, 211, 128 ),
			Vector( -2589, -1136, 105 ),
			Vector( -935, 18, 267 ),
			Vector( -452, -1397, 17 ),
			Vector( 1585, -2758, 200 ),
			Vector( 377, -152, 384 ),
			Vector( 3091, -2715, 412 ),
			Vector( 1454, -927, 264 ),
			Vector( 2868, -1124, 200 ),
			Vector( 2672, 304, 181 ),
			Vector( 1337, 1096, 312 ),
			Vector( 1771, 2293, 128 ),
			Vector( 104, 1766, 264 ),
			Vector( 1248, 3780, 200 ),
			Vector( 176, 3321, 208 ),
			Vector( -837, 4320, 181 ),
			Vector( -1275, 2840, 120 ),
			Vector( -2446, 4263, 120 ),
			Vector( -4070, 4373, 41 ),
			Vector( -3356, 2947, 296 ),
			Vector( -2669, 1976, 128 ),
			Vector( -4308, 1685, 168 )
		]
		life = [
			Vector( -472, 1782, 264 ),
			Vector( 2897, -2551, 200 ),
			Vector( -3320, 3724, 136 ),
			Vector( -3804, 955, 120 ),
			Vector( 2522, -334, 200 ),
			Vector( 663, 3679, 200 ),
			Vector( 1185, -1453, 128 ),
			Vector( -2299, 2217, 128 ),
			Vector( -1374, 3975, 165 ),
			Vector( -1672, -236, 128 ),
			Vector( 313, 252, 128 ),
			Vector( 1426, 1623, 312 )
		]
	}
}
level.survivalCratePoints[ "mp_angel_city" ] <- SurvivalCratePoints_mp_angel_city

function SurvivalCratePoints_mp_backwater()
{
	return {
		items = [
			Vector( -1476, -3408, 69 ),
			Vector( 342, -2821, 200 ),
			Vector( -437, -3413, 59 ),
			Vector( -913, -4802, -113 ),
			Vector( 158, -5100, -92 ),
			Vector( 1216, -4218, 240 ),
			Vector( 1636, -2853, 554 ),
			Vector( 2727, -3809, 77 ),
			Vector( 4102, -4163, 170 ),
			Vector( 5099, -3495, 174 ),
			Vector( 6169, -3525, 332 ),
			Vector( 3543, -2324, 176 ),
			Vector( 6148, -2201, 257 ),
			Vector( 4848, -2094, 97 ),
			Vector( 3361, -899, -48 ),
			Vector( 2359, -1644, 256 ),
			Vector( 2785, 655, -183 ),
			Vector( 1714, -192, -96 ),
			Vector( 1622, 691, -96 ),
			Vector( 492, 483, -166 ),
			Vector( -64, -1008, 96 ),
			Vector( -2897, -512, 527 ),
			Vector( -1392, -1429, 144 ),
			Vector( -938, -2184, 167 )
		]
		life = [
			Vector( 2351, -2204, 439 ),
			Vector( 5981, -2805, 263 ),
			Vector( -2995, -1149, 525 ),
			Vector( -1130, -4046, 26 ),
			Vector( 1285, 1029, -129 ),
			Vector( 114, -609, -181 ),
			Vector( 4107, -3760, 58 ),
			Vector( 4332, -2036, 78 ),
			Vector( -741, -2546, 240 ),
			Vector( 731, -3294, 356 ),
			Vector( 2851, -153, -169 ),
			Vector( -261, -4995, -148 )
		]
	}
}
level.survivalCratePoints[ "mp_backwater" ] <- SurvivalCratePoints_mp_backwater

function SurvivalCratePoints_mp_black_water_canal()
{
	return {
		items = [
			Vector( -320, -112, -384 ),
			Vector( -864, -1680, -153 ),
			Vector( 832, -1456, -15 ),
			Vector( 832, -3232, 312 ),
			Vector( 1888, -3872, -200 ),
			Vector( 2880, -4016, -193 ),
			Vector( 2496, -2944, -172 ),
			Vector( 2144, -1760, -106 ),
			Vector( 4160, -3808, -384 ),
			Vector( 1568, -240, -384 ),
			Vector( 3104, -896, -347 ),
			Vector( 2784, 1200, -117 ),
			Vector( 2464, 3120, -224 ),
			Vector( 1651, 3417, -256 ),
			Vector( 1216, 2432, -240 ),
			Vector( 672, 4384, -260 ),
			Vector( 512, 2928, -257 ),
			Vector( 832, 912, -1 ),
			Vector( -576, 3744, -253 ),
			Vector( -544, 2192, -128 ),
			Vector( -1856, 3296, -384 ),
			Vector( -1728, 1984, -362 ),
			Vector( -352, 816, 3 ),
			Vector( -1152, 400, -376 )
		]
		life = [
			Vector( 736, 1808, -128 ),
			Vector( 2592, -3648, -187 ),
			Vector( 160, 4608, -260 ),
			Vector( -704, -1200, -220 ),
			Vector( -704, 3152, -209 ),
			Vector( 1728, -1888, -79 ),
			Vector( 1312, -3280, 296 ),
			Vector( 2080, 3440, -256 ),
			Vector( -1152, 816, -342 ),
			Vector( 2880, 480, -299 ),
			Vector( 960, 3760, -256 ),
			Vector( 832, -208, -386 )
		]
	}
}
level.survivalCratePoints[ "mp_black_water_canal" ] <- SurvivalCratePoints_mp_black_water_canal

function SurvivalCratePoints_mp_boneyard()
{
	return {
		items = [
			Vector( -3249, -2415, -192 ),
			Vector( -5134, -3478, 14 ),
			Vector( -5794, -5514, 220 ),
			Vector( -3713, -3632, 22 ),
			Vector( -2897, -3563, 37 ),
			Vector( -2884, -5998, 185 ),
			Vector( -2380, -4802, 227 ),
			Vector( -1896, -3354, 44 ),
			Vector( -1203, -2030, -314 ),
			Vector( -691, -4419, 506 ),
			Vector( 487, -1685, 265 ),
			Vector( 2688, -1005, 623 ),
			Vector( 3194, -130, 702 ),
			Vector( 1409, -363, 358 ),
			Vector( -681, -992, -314 ),
			Vector( 2186, 1111, 575 ),
			Vector( 500, 370, 336 ),
			Vector( 1402, 1887, 541 ),
			Vector( -271, 1806, 150 ),
			Vector( -1243, 162, -350 ),
			Vector( -2638, 3445, 233 ),
			Vector( -2203, 1131, 65 ),
			Vector( -2712, 575, -126 ),
			Vector( -2844, -627, -2 )
		]
		life = [
			Vector( -769, -5, -303 ),
			Vector( -5108, -3917, 16 ),
			Vector( 3013, -537, 680 ),
			Vector( -1278, -3809, 141 ),
			Vector( -2252, 2586, 93 ),
			Vector( 139, 1715, 154 ),
			Vector( -2845, -3101, -4 ),
			Vector( 596, -83, 298 ),
			Vector( -2995, -125, -12 ),
			Vector( -2625, -5673, 183 ),
			Vector( -1036, -1984, -98 ),
			Vector( 2134, 611, 436 )
		]
	}
}
level.survivalCratePoints[ "mp_boneyard" ] <- SurvivalCratePoints_mp_boneyard

function SurvivalCratePoints_mp_box()
{
	return {
		items = [
			Vector( -417, -860, 0 ),
			Vector( -990, -1238, 0 ),
			Vector( -990, -1910, 0 ),
			Vector( -254, -1622, 0 ),
			Vector( -286, -2198, 0 ),
			Vector( 226, -1910, 0 ),
			Vector( 130, -1270, 0 ),
			Vector( 738, -2198, 0 ),
			Vector( 770, -1910, 0 ),
			Vector( 770, -1238, 0 ),
			Vector( 1055, -604, 0 ),
			Vector( 223, -604, 0 ),
			Vector( 631, -380, -128 ),
			Vector( 991, 68, 0 ),
			Vector( 447, -28, 0 ),
			Vector( 767, 836, 0 ),
			Vector( 223, 836, 0 ),
			Vector( -126, 394, 0 ),
			Vector( -257, 836, 0 ),
			Vector( -1057, 836, 0 ),
			Vector( -1054, 458, 0 ),
			Vector( -369, -380, -128 ),
			Vector( -833, -108, 0 ),
			Vector( -769, -316, 0 )
		]
		life = [
			Vector( -1, -380, -128 ),
			Vector( 1058, -1622, 0 ),
			Vector( 767, 1124, 0 ),
			Vector( -670, -1910, 0 ),
			Vector( -769, 836, 0 ),
			Vector( 767, -604, 0 ),
			Vector( -1057, 68, 0 ),
			Vector( 130, -1526, 0 ),
			Vector( -670, -1622, 0 ),
			Vector( -257, 1124, 0 ),
			Vector( 770, 458, 0 ),
			Vector( -769, -604, 0 )
		]
	}
}
level.survivalCratePoints[ "mp_box" ] <- SurvivalCratePoints_mp_box

function SurvivalCratePoints_mp_coliseum()
{
	return {
		items = [
			Vector( -544, -64, -1 ),
			Vector( -800, -416, -1 ),
			Vector( -544, -448, -1 ),
			Vector( -320, -288, 3 ),
			Vector( -448, -608, -1 ),
			Vector( -224, -576, -1 ),
			Vector( -64, -928, -1 ),
			Vector( 352, -640, -1 ),
			Vector( 352, -448, -1 ),
			Vector( 640, -448, -1 ),
			Vector( 832, -224, -1 ),
			Vector( 96, 32, 4 ),
			Vector( 512, 96, -1 ),
			Vector( 832, 256, -1 ),
			Vector( 640, 512, -1 ),
			Vector( 384, 448, -1 ),
			Vector( 384, 768, -1 ),
			Vector( 32, 960, -1 ),
			Vector( 0, 512, -1 ),
			Vector( -320, 576, -1 ),
			Vector( -448, 704, -1 ),
			Vector( -256, 256, 3 ),
			Vector( -800, 544, -1 ),
			Vector( -800, 160, -1 )
		]
		life = [
			Vector( 0, -64, 6 ),
			Vector( -576, 672, -1 ),
			Vector( 288, 672, -1 ),
			Vector( -192, -896, -1 ),
			Vector( -576, 64, -1 ),
			Vector( 896, 128, -1 ),
			Vector( 416, -64, 3 ),
			Vector( -576, -640, -1 ),
			Vector( -608, 352, -1 ),
			Vector( 32, 384, 3 ),
			Vector( 512, 352, -1 ),
			Vector( 256, -736, -1 )
		]
	}
}
level.survivalCratePoints[ "mp_coliseum" ] <- SurvivalCratePoints_mp_coliseum

function SurvivalCratePoints_mp_coliseum_column()
{
	return {
		items = [
			Vector( -544, -64, -1 ),
			Vector( -800, -416, -1 ),
			Vector( -320, -288, 3 ),
			Vector( -448, -608, -1 ),
			Vector( -224, -576, -1 ),
			Vector( -64, -928, -1 ),
			Vector( 352, -640, -1 ),
			Vector( 352, -448, -1 ),
			Vector( 640, -448, -1 ),
			Vector( 832, -224, -1 ),
			Vector( 96, 32, 4 ),
			Vector( 512, 96, -1 ),
			Vector( 832, 256, -1 ),
			Vector( 640, 512, -1 ),
			Vector( 384, 448, -1 ),
			Vector( 512, 800, -1 ),
			Vector( 32, 384, 3 ),
			Vector( 32, 736, -1 ),
			Vector( -224, 544, -1 ),
			Vector( -448, 704, -1 ),
			Vector( -192, 160, 3 ),
			Vector( -800, 544, -1 ),
			Vector( -608, 352, -1 ),
			Vector( -800, 160, -1 )
		]
		life = [
			Vector( 0, -64, 6 ),
			Vector( 64, -736, -1 ),
			Vector( 768, 384, -1 ),
			Vector( -96, 608, -1 ),
			Vector( -576, 672, -1 ),
			Vector( -544, -320, -1 ),
			Vector( 416, -64, 3 ),
			Vector( -576, -640, -1 ),
			Vector( 416, 576, -1 ),
			Vector( 384, -768, -1 ),
			Vector( -480, 288, -1 ),
			Vector( 896, 128, -1 )
		]
	}
}
level.survivalCratePoints[ "mp_coliseum_column" ] <- SurvivalCratePoints_mp_coliseum_column

function SurvivalCratePoints_mp_colony()
{
	return {
		items = [
			Vector( -3355, -62, 118 ),
			Vector( -4137, -2288, 131 ),
			Vector( -942, 951, 36 ),
			Vector( -3126, -1774, 121 ),
			Vector( -1482, -338, 85 ),
			Vector( -2368, -3011, 223 ),
			Vector( -1354, -2030, 184 ),
			Vector( -268, -379, 96 ),
			Vector( 324, -1714, 245 ),
			Vector( 1727, -1768, 246 ),
			Vector( 1984, -697, 203 ),
			Vector( 1041, 860, 15 ),
			Vector( 1737, 1927, 6 ),
			Vector( 2137, 3668, 160 ),
			Vector( 231, 2436, 8 ),
			Vector( 1792, 5458, 39 ),
			Vector( 154, 4379, 14 ),
			Vector( 422, 5932, -68 ),
			Vector( -526, 3377, -14 ),
			Vector( -988, 5994, -136 ),
			Vector( -1826, 4677, -7 ),
			Vector( -1097, 2190, 18 ),
			Vector( -2472, 3012, -62 ),
			Vector( -2155, 1561, 17 )
		]
		life = [
			Vector( -576, 659, 35 ),
			Vector( 1055, 5420, -44 ),
			Vector( -3694, -2181, 122 ),
			Vector( -2295, 2434, 4 ),
			Vector( 1183, 1983, 8 ),
			Vector( 872, -1493, 235 ),
			Vector( -1743, -2208, 182 ),
			Vector( -2954, -402, 74 ),
			Vector( -331, 2855, -56 ),
			Vector( 1756, 467, 58 ),
			Vector( -749, 5167, 20 ),
			Vector( 2313, 3415, 24 )
		]
	}
}
level.survivalCratePoints[ "mp_colony" ] <- SurvivalCratePoints_mp_colony

function SurvivalCratePoints_mp_colony02()
{
	return {
		items = [
			Vector( -1320, 572, 56 ),
			Vector( -1696, -448, 91 ),
			Vector( -128, 352, 39 ),
			Vector( -1696, -1632, 181 ),
			Vector( -864, -640, 99 ),
			Vector( -448, -1696, 165 ),
			Vector( 480, -896, 171 ),
			Vector( 864, -1664, 241 ),
			Vector( 1984, -1952, 272 ),
			Vector( 2016, -1120, 233 ),
			Vector( 960, 192, 36 ),
			Vector( 2304, -640, 175 ),
			Vector( 1696, 1024, 17 ),
			Vector( 1952, 1888, 11 ),
			Vector( 1888, 2944, -6 ),
			Vector( 2400, 4096, 18 ),
			Vector( 896, 2784, -25 ),
			Vector( 1056, 3872, 1 ),
			Vector( 448, 1280, 20 ),
			Vector( -320, 3648, -36 ),
			Vector( -160, 2272, -5 ),
			Vector( -1207, 2740, 0 ),
			Vector( -672, 1536, 5 ),
			Vector( -1824, 1440, 18 )
		]
		life = [
			Vector( -512, 544, 21 ),
			Vector( 1536, -1664, 244 ),
			Vector( -1312, -1792, 179 ),
			Vector( 2400, 3424, 26 ),
			Vector( -64, 3264, -50 ),
			Vector( -1312, 2336, 12 ),
			Vector( 2144, -128, 170 ),
			Vector( -1696, 384, 61 ),
			Vector( -576, -1248, 170 ),
			Vector( 1184, 2208, 3 ),
			Vector( 1536, 3616, 17 ),
			Vector( 1888, 1408, 13 )
		]
	}
}
level.survivalCratePoints[ "mp_colony02" ] <- SurvivalCratePoints_mp_colony02

function SurvivalCratePoints_mp_complex3()
{
	return {
		items = [
			Vector( -7232, -1984, 588 ),
			Vector( -7776, -3232, 580 ),
			Vector( -8992, -4000, 580 ),
			Vector( -8384, -3840, 580 ),
			Vector( -5152, -2304, 698 ),
			Vector( -5792, -4096, 560 ),
			Vector( -4160, -4208, 645 ),
			Vector( -3220, -3668, 645 ),
			Vector( -4032, -2144, 692 ),
			Vector( -1984, -3168, 644 ),
			Vector( -480, -2848, 520 ),
			Vector( -2752, -2176, 644 ),
			Vector( -832, -1696, 512 ),
			Vector( -1664, -1056, 512 ),
			Vector( -768, -320, 591 ),
			Vector( -672, 832, 558 ),
			Vector( -1600, 512, 558 ),
			Vector( -3008, -384, 517 ),
			Vector( -4416, 128, 562 ),
			Vector( -5581, 501, 580 ),
			Vector( -6784, 256, 576 ),
			Vector( -7488, -608, 576 ),
			Vector( -6377, -1201, 516 ),
			Vector( -8224, -1408, 580 )
		]
		life = [
			Vector( -4576, -2208, 698 ),
			Vector( -8256, -3392, 581 ),
			Vector( -448, 480, 586 ),
			Vector( -480, -2432, 517 ),
			Vector( -6848, -864, 524 ),
			Vector( -5595, -3691, 608 ),
			Vector( -4932, -35, 580 ),
			Vector( -1216, -1088, 512 ),
			Vector( -4610, -4409, 645 ),
			Vector( -7833, -1973, 580 ),
			Vector( -2560, -3040, 644 ),
			Vector( -1568, 1024, 558 )
		]
	}
}
level.survivalCratePoints[ "mp_complex3" ] <- SurvivalCratePoints_mp_complex3

function SurvivalCratePoints_mp_corporate()
{
	return {
		items = [
			Vector( -1537, 125, -1472 ),
			Vector( 383, 169, -698 ),
			Vector( -609, -581, -695 ),
			Vector( -1586, -1815, -1376 ),
			Vector( -483, -950, -1368 ),
			Vector( -266, -3000, -1305 ),
			Vector( 979, -1318, -744 ),
			Vector( 1502, -2538, -1147 ),
			Vector( 2670, -2286, -754 ),
			Vector( 3407, -2842, -1024 ),
			Vector( 2679, -1267, -744 ),
			Vector( 3737, -1212, -1024 ),
			Vector( 1993, 109, -1024 ),
			Vector( 3455, 495, -698 ),
			Vector( 4032, 1447, -1000 ),
			Vector( 2740, 2075, -1024 ),
			Vector( 2505, 3610, -261 ),
			Vector( 2313, 3493, -864 ),
			Vector( 1502, 3161, -173 ),
			Vector( 1006, 1943, -1024 ),
			Vector( 539, 3644, -1024 ),
			Vector( 248, 2781, -676 ),
			Vector( -1031, 3181, -1104 ),
			Vector( -758, 1468, -1189 )
		]
		life = [
			Vector( 936, 751, -760 ),
			Vector( 182, -3191, -1255 ),
			Vector( 2980, -2228, -894 ),
			Vector( 2334, 3606, -464 ),
			Vector( -527, 2801, -920 ),
			Vector( -753, -91, -1055 ),
			Vector( 3583, 506, -1024 ),
			Vector( 857, 3363, -864 ),
			Vector( -1125, -1853, -1383 ),
			Vector( 327, -1230, -864 ),
			Vector( 2566, 1713, -1016 ),
			Vector( 2560, -1184, -1024 )
		]
	}
}
level.survivalCratePoints[ "mp_corporate" ] <- SurvivalCratePoints_mp_corporate

function SurvivalCratePoints_mp_crashsite3()
{
	return {
		items = [
			Vector( -8608, -1888, 626 ),
			Vector( -8448, -2656, 631 ),
			Vector( -8032, -2720, 616 ),
			Vector( -7456, -3360, 685 ),
			Vector( -5344, -2016, 963 ),
			Vector( -6585, -4513, 676 ),
			Vector( -5760, -3552, 922 ),
			Vector( -4896, -2688, 960 ),
			Vector( -4416, -2208, 934 ),
			Vector( -2784, -2272, 708 ),
			Vector( -1043, -2992, 931 ),
			Vector( -544, -2176, 842 ),
			Vector( -1408, -1600, 593 ),
			Vector( -800, -832, 624 ),
			Vector( -1408, -352, 499 ),
			Vector( -1024, 640, 537 ),
			Vector( -1696, 352, 563 ),
			Vector( -968, 1362, 587 ),
			Vector( -1664, 1248, 627 ),
			Vector( -2624, 1184, 615 ),
			Vector( -3968, 608, 966 ),
			Vector( -4510, 807, 1084 ),
			Vector( -5888, 928, 1393 ),
			Vector( -6528, 1568, 1360 )
		]
		life = [
			Vector( -3072, -2368, 688 ),
			Vector( -8672, -1632, 627 ),
			Vector( -1568, 1504, 639 ),
			Vector( -4480, 1344, 1114 ),
			Vector( -6030, -3562, 880 ),
			Vector( -1408, -640, 499 ),
			Vector( -4906, -2244, 961 ),
			Vector( -1271, -2801, 964 ),
			Vector( -1920, 544, 593 ),
			Vector( -7136, -3552, 666 ),
			Vector( -7712, -2560, 611 ),
			Vector( -8672, -3040, 638 )
		]
	}
}
level.survivalCratePoints[ "mp_crashsite3" ] <- SurvivalCratePoints_mp_crashsite3

function SurvivalCratePoints_mp_drydock()
{
	return {
		items = [
			Vector( -1321, -160, 320 ),
			Vector( -857, -1570, 409 ),
			Vector( -1280, -2960, 144 ),
			Vector( -192, -1296, 256 ),
			Vector( -384, -2848, 166 ),
			Vector( -512, -3536, 141 ),
			Vector( 352, -3184, 166 ),
			Vector( 1024, -3200, 135 ),
			Vector( 1216, -1968, 240 ),
			Vector( 1280, -928, 256 ),
			Vector( 2720, -608, 5 ),
			Vector( 2112, 288, 256 ),
			Vector( 3040, 544, -109 ),
			Vector( 3200, 1632, -71 ),
			Vector( 1376, 1568, 256 ),
			Vector( 1408, 2880, 82 ),
			Vector( 1088, 3712, 232 ),
			Vector( 640, 4736, 203 ),
			Vector( 416, 2912, 86 ),
			Vector( 512, 288, 266 ),
			Vector( -52, 1579, 256 ),
			Vector( -1081, 2754, 74 ),
			Vector( -1344, 1824, 232 ),
			Vector( -672, 160, 408 )
		]
		life = [
			Vector( 480, -128, 266 ),
			Vector( 599, -2550, 224 ),
			Vector( -768, 3008, 156 ),
			Vector( 3264, 1056, -85 ),
			Vector( 2432, -320, -45 ),
			Vector( 1056, 3168, 105 ),
			Vector( -1568, 160, 296 ),
			Vector( -448, -1760, 240 ),
			Vector( 1401, -1490, 268 ),
			Vector( -768, 1984, 232 ),
			Vector( 928, 1472, 255 ),
			Vector( 1472, -3008, 100 )
		]
	}
}
level.survivalCratePoints[ "mp_drydock" ] <- SurvivalCratePoints_mp_drydock

function SurvivalCratePoints_mp_eden()
{
	return {
		items = [
			Vector( -1728, -944, 72 ),
			Vector( 320, -288, 57 ),
			Vector( -1571, -1758, 89 ),
			Vector( -320, -1504, 64 ),
			Vector( 1312, -1664, 64 ),
			Vector( 1504, -2832, 64 ),
			Vector( 2464, -2752, 69 ),
			Vector( 1448, -400, 62 ),
			Vector( 2592, -1632, 64 ),
			Vector( 3584, -1392, 72 ),
			Vector( 4608, -1520, 64 ),
			Vector( 2752, -432, 64 ),
			Vector( 4576, -80, 68 ),
			Vector( 3752, 679, 69 ),
			Vector( 2560, 896, 63 ),
			Vector( 2656, 2816, 120 ),
			Vector( 1741, 2272, 67 ),
			Vector( 928, 1152, 54 ),
			Vector( -64, 1760, 64 ),
			Vector( -1472, 3264, 136 ),
			Vector( -832, 2432, 140 ),
			Vector( -1920, 1664, 167 ),
			Vector( -1088, 320, 64 ),
			Vector( -2208, 224, 60 )
		]
		life = [
			Vector( -76, -143, 64 ),
			Vector( -1866, 2546, 161 ),
			Vector( 4288, -1232, 67 ),
			Vector( 2464, 2400, 64 ),
			Vector( -1184, -1568, 87 ),
			Vector( 1736, -1778, 64 ),
			Vector( -1856, 16, 68 ),
			Vector( 2944, 352, 72 ),
			Vector( 864, 2112, 144 ),
			Vector( 2976, -1429, 72 ),
			Vector( -1024, 1280, 67 ),
			Vector( 4640, -576, 64 )
		]
	}
}
level.survivalCratePoints[ "mp_eden" ] <- SurvivalCratePoints_mp_eden

function SurvivalCratePoints_mp_forwardbase_kodai()
{
	return {
		items = [
			Vector( -2048, -1632, 823 ),
			Vector( -2249, -2681, 813 ),
			Vector( -1024, -1616, 808 ),
			Vector( -128, -640, 799 ),
			Vector( 128, -2928, 801 ),
			Vector( 576, -2000, 952 ),
			Vector( 1152, -2544, 792 ),
			Vector( 2041, -3165, 811 ),
			Vector( 1792, -1264, 810 ),
			Vector( 2944, 256, 944 ),
			Vector( 1476, 473, 960 ),
			Vector( 3904, 1728, 944 ),
			Vector( 736, 384, 1388 ),
			Vector( 2855, 2083, 944 ),
			Vector( 1856, 2560, 943 ),
			Vector( 896, 1728, 1368 ),
			Vector( 352, 3328, 960 ),
			Vector( -64, 1216, 800 ),
			Vector( -917, 2142, 1096 ),
			Vector( -672, 1216, 1422 ),
			Vector( -2592, 1792, 983 ),
			Vector( -2510, 651, 1000 ),
			Vector( -3328, 736, 1016 ),
			Vector( -1184, 160, 1349 )
		]
		life = [
			Vector( 704, 800, 1096 ),
			Vector( -1920, -2288, 807 ),
			Vector( 3712, 1248, 944 ),
			Vector( -2432, 1344, 1015 ),
			Vector( 1664, -2128, 795 ),
			Vector( 480, 2816, 960 ),
			Vector( -366, 2155, 960 ),
			Vector( 2080, -128, 930 ),
			Vector( -547, -656, 770 ),
			Vector( 1824, 2080, 941 ),
			Vector( -1152, 672, 1344 ),
			Vector( -256, -3040, 792 )
		]
	}
}
level.survivalCratePoints[ "mp_forwardbase_kodai" ] <- SurvivalCratePoints_mp_forwardbase_kodai

function SurvivalCratePoints_mp_fracture()
{
	return {
		items = [
			Vector( -2073, -928, 186 ),
			Vector( -296, -1130, 401 ),
			Vector( -4303, -2150, 444 ),
			Vector( -2879, -3120, 299 ),
			Vector( -4377, -4292, 95 ),
			Vector( -658, -2451, 284 ),
			Vector( -968, -3776, 313 ),
			Vector( -2001, -5560, 171 ),
			Vector( 12, -5293, 233 ),
			Vector( 789, -3420, 319 ),
			Vector( 1954, -1801, 144 ),
			Vector( 3405, -3185, -32 ),
			Vector( 4451, -1855, -128 ),
			Vector( 3286, -1104, 32 ),
			Vector( 6511, 712, 11 ),
			Vector( 4040, 512, -46 ),
			Vector( 6514, 3768, -181 ),
			Vector( 5342, 3411, -44 ),
			Vector( 3793, 2399, 100 ),
			Vector( 2190, 402, 128 ),
			Vector( 4341, 4559, 2 ),
			Vector( 3169, 3446, -32 ),
			Vector( 2313, 2450, 106 ),
			Vector( 643, 258, 186 )
		]
		life = [
			Vector( 2262, -1869, 322 ),
			Vector( 5424, 3852, 12 ),
			Vector( -4080, -2863, 202 ),
			Vector( -384, -5189, 301 ),
			Vector( -1279, -806, 256 ),
			Vector( 3354, 2995, -32 ),
			Vector( 6042, 106, -205 ),
			Vector( 3684, -2155, -66 ),
			Vector( -2374, -3670, 300 ),
			Vector( 3726, 1006, -64 ),
			Vector( 1622, 483, 162 ),
			Vector( 702, -3181, 482 )
		]
	}
}
level.survivalCratePoints[ "mp_fracture" ] <- SurvivalCratePoints_mp_fracture

function SurvivalCratePoints_mp_glitch()
{
	return {
		items = [
			Vector( -3808, -64, 12 ),
			Vector( -3168, -704, 2 ),
			Vector( -2208, -512, 7 ),
			Vector( -3936, -1408, 10 ),
			Vector( -1504, -736, -9 ),
			Vector( -3136, -1968, 19 ),
			Vector( -2048, -1872, 103 ),
			Vector( -1120, -1824, 12 ),
			Vector( -736, -1088, 2 ),
			Vector( -64, -1152, -2 ),
			Vector( 1440, -768, 23 ),
			Vector( 2080, -160, -6 ),
			Vector( 3488, 96, 15 ),
			Vector( 3232, 736, 24 ),
			Vector( 1952, 1056, 17 ),
			Vector( 3360, 1952, 20 ),
			Vector( 1184, 896, 280 ),
			Vector( 2336, 2432, 37 ),
			Vector( 416, 1280, 2 ),
			Vector( 864, 2272, 39 ),
			Vector( -352, 1280, -1 ),
			Vector( -352, 128, -56 ),
			Vector( -2016, 992, 29 ),
			Vector( -2528, 384, 1 )
		]
		life = [
			Vector( -64, 896, -1 ),
			Vector( -3808, -1024, -12 ),
			Vector( 2976, 1760, 69 ),
			Vector( -1280, -2192, 56 ),
			Vector( 1824, 160, 3 ),
			Vector( 1184, 1920, 18 ),
			Vector( -3680, 416, 24 ),
			Vector( -1632, -480, 272 ),
			Vector( -256, -512, -5 ),
			Vector( 1056, 928, 0 ),
			Vector( 3104, 256, 23 ),
			Vector( -2560, -1600, 43 )
		]
	}
}
level.survivalCratePoints[ "mp_glitch" ] <- SurvivalCratePoints_mp_glitch

function SurvivalCratePoints_mp_grave()
{
	return {
		items = [
			Vector( -416, -4816, 2242 ),
			Vector( 672, -5552, 2304 ),
			Vector( -640, -6256, 2080 ),
			Vector( 2624, -5376, 2226 ),
			Vector( 2016, -6448, 2242 ),
			Vector( 4384, -6192, 2248 ),
			Vector( 6880, -6016, 2244 ),
			Vector( 6432, -5568, 2242 ),
			Vector( 10272, -6240, 1987 ),
			Vector( 10944, -6384, 1916 ),
			Vector( 7936, -4592, 2184 ),
			Vector( 9632, -3616, 2091 ),
			Vector( 10848, -2400, 1946 ),
			Vector( 8160, -3072, 2244 ),
			Vector( 6432, -3520, 2243 ),
			Vector( 8352, -2272, 2242 ),
			Vector( 5952, -1952, 2242 ),
			Vector( 5024, -3968, 2255 ),
			Vector( 4384, -2176, 2116 ),
			Vector( 1664, -1984, 2163 ),
			Vector( 96, -2048, 2109 ),
			Vector( 3776, -3776, 2237 ),
			Vector( 2464, -3776, 2242 ),
			Vector( 928, -3936, 2239 )
		]
		life = [
			Vector( 4512, -3808, 1962 ),
			Vector( 10368, -5840, 1951 ),
			Vector( -465, -4323, 2242 ),
			Vector( 8448, -2720, 2242 ),
			Vector( 2464, -2560, 2181 ),
			Vector( 416, -5936, 2245 ),
			Vector( 6884, -5009, 2242 ),
			Vector( 5536, -2240, 2236 ),
			Vector( 9312, -4160, 2054 ),
			Vector( 3936, -6224, 2246 ),
			Vector( 1952, -4192, 2242 ),
			Vector( 10560, -2720, 2009 )
		]
	}
}
level.survivalCratePoints[ "mp_grave" ] <- SurvivalCratePoints_mp_grave

function SurvivalCratePoints_mp_harmony_mines()
{
	return {
		items = [
			Vector( -3206, -1372, 160 ),
			Vector( -4470, -1421, 63 ),
			Vector( -3688, -2529, 104 ),
			Vector( -3253, -3339, 742 ),
			Vector( -3684, -4088, 102 ),
			Vector( -2480, -3968, 336 ),
			Vector( -2009, -2268, 226 ),
			Vector( -2016, -4813, 197 ),
			Vector( -1332, -3484, 197 ),
			Vector( 290, -4020, 0 ),
			Vector( 1047, -4047, -88 ),
			Vector( 717, -2295, 11 ),
			Vector( -677, -1341, 224 ),
			Vector( 406, -457, 224 ),
			Vector( 1597, 1703, 105 ),
			Vector( 610, 1269, 223 ),
			Vector( -653, 1431, 222 ),
			Vector( -1127, 480, 224 ),
			Vector( -2341, 1464, 80 ),
			Vector( -1898, -957, 368 ),
			Vector( -2336, -256, 224 ),
			Vector( -4114, 1459, -186 ),
			Vector( -3796, 68, 80 ),
			Vector( -4771, 335, -66 )
		]
		life = [
			Vector( -1305, -1152, 368 ),
			Vector( 1168, 1860, 151 ),
			Vector( 663, -3652, -32 ),
			Vector( -4250, 846, -192 ),
			Vector( -2525, -4448, 480 ),
			Vector( -4092, -2341, -10 ),
			Vector( -1614, 1048, 224 ),
			Vector( 475, 473, 224 ),
			Vector( -1269, -3810, 334 ),
			Vector( -3008, -320, 224 ),
			Vector( -2381, -2415, 214 ),
			Vector( 58, -1487, 64 )
		]
	}
}
level.survivalCratePoints[ "mp_harmony_mines" ] <- SurvivalCratePoints_mp_harmony_mines

function SurvivalCratePoints_mp_haven()
{
	return {
		items = [
			Vector( -685, -116, -152 ),
			Vector( -1950, -240, -192 ),
			Vector( -3876, -669, -278 ),
			Vector( -2973, -2611, -248 ),
			Vector( -1425, -1900, -184 ),
			Vector( -1537, -3768, -260 ),
			Vector( 369, -3390, -263 ),
			Vector( 319, -1797, -184 ),
			Vector( 2524, -3281, -241 ),
			Vector( 1870, -1770, -192 ),
			Vector( 3052, -1624, -24 ),
			Vector( 4483, -1465, -248 ),
			Vector( 408, -119, -184 ),
			Vector( 3492, 402, 70 ),
			Vector( 1775, 466, 72 ),
			Vector( 3990, 2576, 40 ),
			Vector( 1807, 1935, 64 ),
			Vector( 2296, 3266, 82 ),
			Vector( 499, 2735, 72 ),
			Vector( -114, 1390, -184 ),
			Vector( -1967, 2885, -184 ),
			Vector( -3402, 2855, -259 ),
			Vector( -1732, 1356, -184 ),
			Vector( -4100, 1239, -278 )
		]
		life = [
			Vector( 1394, 757, 80 ),
			Vector( -2640, -2008, -188 ),
			Vector( 3935, -1572, -237 ),
			Vector( 3261, 2832, 82 ),
			Vector( -2413, 2269, -184 ),
			Vector( -35, -3364, -263 ),
			Vector( 922, 2631, 72 ),
			Vector( 1829, -2262, -173 ),
			Vector( -305, -731, -152 ),
			Vector( 3076, 724, 79 ),
			Vector( -585, 1034, 145 ),
			Vector( -2777, 558, -183 )
		]
	}
}
level.survivalCratePoints[ "mp_haven" ] <- SurvivalCratePoints_mp_haven

function SurvivalCratePoints_mp_homestead()
{
	return {
		items = [
			Vector( -3312, -1212, -115 ),
			Vector( -3528, -3072, -102 ),
			Vector( -1908, -2544, -111 ),
			Vector( -648, -1968, -169 ),
			Vector( 540, -1416, -149 ),
			Vector( -2268, -4140, -98 ),
			Vector( -518, -3324, -114 ),
			Vector( -216, -5148, -101 ),
			Vector( 720, -3600, -136 ),
			Vector( 2340, -3096, 51 ),
			Vector( 4259, -2815, 132 ),
			Vector( 3852, -1500, 18 ),
			Vector( 5917, -1159, -86 ),
			Vector( 6732, 276, -157 ),
			Vector( 5904, 876, -95 ),
			Vector( 4392, 588, -99 ),
			Vector( 5076, 2772, -55 ),
			Vector( 2736, 444, -141 ),
			Vector( 3456, 2160, -28 ),
			Vector( 4032, 3636, -110 ),
			Vector( 432, 1080, 78 ),
			Vector( -900, 1116, -167 ),
			Vector( -3024, 372, -129 ),
			Vector( -936, -336, 31 )
		]
		life = [
			Vector( 900, -1068, -178 ),
			Vector( -3154, -2891, -70 ),
			Vector( 6264, 300, -79 ),
			Vector( 4104, 3204, -32 ),
			Vector( -216, -4716, -59 ),
			Vector( -2448, -120, 44 ),
			Vector( 4356, -1860, 16 ),
			Vector( -756, -2388, -123 ),
			Vector( 5040, 1656, 55 ),
			Vector( -720, 696, -163 ),
			Vector( 1836, -3096, 43 ),
			Vector( 2952, 864, -155 )
		]
	}
}
level.survivalCratePoints[ "mp_homestead" ] <- SurvivalCratePoints_mp_homestead

function SurvivalCratePoints_mp_lagoon()
{
	return {
		items = [
			Vector( -8146, 982, 1 ),
			Vector( -6635, -210, 1 ),
			Vector( -6201, -2355, 26 ),
			Vector( -3205, 1118, 122 ),
			Vector( -4574, -1821, 25 ),
			Vector( -2315, -997, 191 ),
			Vector( -1066, 668, 0 ),
			Vector( 1099, 1327, 536 ),
			Vector( 2640, 963, 580 ),
			Vector( 4083, 980, 928 ),
			Vector( 2653, 2310, 587 ),
			Vector( 1218, 4366, 59 ),
			Vector( -197, 4021, 51 ),
			Vector( 458, 5114, 192 ),
			Vector( 1133, 6757, 54 ),
			Vector( -1018, 5774, 74 ),
			Vector( -689, 8269, 65 ),
			Vector( -2417, 9080, 0 ),
			Vector( -5160, 8368, 25 ),
			Vector( -3692, 5551, 49 ),
			Vector( -5883, 6679, 25 ),
			Vector( -6945, 4019, 0 ),
			Vector( -2800, 3334, 27 ),
			Vector( -4442, 3287, 28 )
		]
		life = [
			Vector( -1939, 4587, 17 ),
			Vector( -5366, -1487, 7 ),
			Vector( 3561, 877, 832 ),
			Vector( -5269, 7200, 32 ),
			Vector( -7947, 629, 1 ),
			Vector( 164, 6872, 54 ),
			Vector( -1928, -747, 190 ),
			Vector( 786, 4772, 193 ),
			Vector( -3248, 1661, 0 ),
			Vector( 162, 1423, 27 ),
			Vector( -5598, 4349, 24 ),
			Vector( -2858, 9080, 0 )
		]
	}
}
level.survivalCratePoints[ "mp_lagoon" ] <- SurvivalCratePoints_mp_lagoon

function SurvivalCratePoints_mp_lf_deck()
{
	return {
		items = [
			Vector( -768, -64, 136 ),
			Vector( -640, -672, 1 ),
			Vector( -160, -128, 208 ),
			Vector( -736, -1216, 1 ),
			Vector( -608, -1504, 1 ),
			Vector( -320, -1248, 272 ),
			Vector( -128, -704, 1 ),
			Vector( -32, -1504, 164 ),
			Vector( 352, -768, 1 ),
			Vector( 768, -1760, 1 ),
			Vector( 864, -1248, 136 ),
			Vector( 608, -256, 208 ),
			Vector( 768, 608, 208 ),
			Vector( 256, 384, 208 ),
			Vector( 1024, 1216, 208 ),
			Vector( 896, 1824, 136 ),
			Vector( 896, 2240, 1 ),
			Vector( 384, 1120, 1 ),
			Vector( 192, 2080, 1 ),
			Vector( 96, 1312, 1 ),
			Vector( -128, 1952, 164 ),
			Vector( -768, 1856, 1 ),
			Vector( -608, 1120, 1 ),
			Vector( -736, 576, 136 )
		]
		life = [
			Vector( 352, 128, 208 ),
			Vector( -576, -1760, 1 ),
			Vector( -736, 1600, 1 ),
			Vector( 512, -1696, 7 ),
			Vector( 608, 1984, 136 ),
			Vector( 640, -608, 1 ),
			Vector( -128, -1216, 1 ),
			Vector( -320, 1504, 8 ),
			Vector( 640, 1152, 1 ),
			Vector( 96, -480, 1 ),
			Vector( -576, 256, 136 ),
			Vector( -96, 992, 1 )
		]
	}
}
level.survivalCratePoints[ "mp_lf_deck" ] <- SurvivalCratePoints_mp_lf_deck

function SurvivalCratePoints_mp_lf_meadow()
{
	return {
		items = [
			Vector( -576, 224, 15 ),
			Vector( 64, 64, 18 ),
			Vector( -672, -800, 85 ),
			Vector( -704, -1536, 28 ),
			Vector( -96, -576, 134 ),
			Vector( -160, -1536, 16 ),
			Vector( 192, -960, 132 ),
			Vector( 672, -1472, 25 ),
			Vector( 1184, -1792, 21 ),
			Vector( 1184, -1376, 6 ),
			Vector( 1152, -768, 17 ),
			Vector( 928, -288, 13 ),
			Vector( 1120, 384, 12 ),
			Vector( 1280, 1472, 4 ),
			Vector( 864, 1120, 112 ),
			Vector( 1056, 1888, 7 ),
			Vector( 672, 1632, 21 ),
			Vector( 352, 768, 259 ),
			Vector( 416, 2080, 5 ),
			Vector( 160, 1504, 19 ),
			Vector( -544, 2336, 42 ),
			Vector( -160, 928, 19 ),
			Vector( -576, 1504, 128 ),
			Vector( -672, 736, 12 )
		]
		life = [
			Vector( -64, 448, 19 ),
			Vector( -416, -1344, 15 ),
			Vector( 800, 2336, 32 ),
			Vector( -800, 1856, 128 ),
			Vector( 832, -928, 141 ),
			Vector( 1376, 704, 4 ),
			Vector( -672, -96, 13 ),
			Vector( 544, 1376, 124 ),
			Vector( 320, -1664, 6 ),
			Vector( 64, 2016, 10 ),
			Vector( -672, 1088, 123 ),
			Vector( 224, -576, 141 )
		]
	}
}
level.survivalCratePoints[ "mp_lf_meadow" ] <- SurvivalCratePoints_mp_lf_meadow

function SurvivalCratePoints_mp_lf_stacks()
{
	return {
		items = [
			Vector( -704, -64, 1 ),
			Vector( -576, -736, 1 ),
			Vector( -608, -1760, 1 ),
			Vector( -224, -1248, 1 ),
			Vector( 128, -384, 1 ),
			Vector( 224, -1472, 1 ),
			Vector( 288, -992, 1 ),
			Vector( 704, -1248, 1 ),
			Vector( 704, -704, 1 ),
			Vector( 1216, -1472, 1 ),
			Vector( 1248, -768, 1 ),
			Vector( 1088, -96, 1 ),
			Vector( 608, 352, 1 ),
			Vector( 1248, 1024, 1 ),
			Vector( 1280, 2016, 1 ),
			Vector( 960, 1600, 1 ),
			Vector( 608, 1920, 1 ),
			Vector( 384, 928, 1 ),
			Vector( 288, 1632, 1 ),
			Vector( -64, 1088, 1 ),
			Vector( -320, 1568, 1 ),
			Vector( -736, 2048, 1 ),
			Vector( -480, 832, 1 ),
			Vector( -352, 352, 1 )
		]
		life = [
			Vector( 128, 320, 1 ),
			Vector( 1408, -1728, 1 ),
			Vector( 736, 2368, 1 ),
			Vector( -768, -1248, 1 ),
			Vector( -352, 1824, 1 ),
			Vector( 1312, 160, 1 ),
			Vector( -800, -320, 1 ),
			Vector( 896, 1344, 1 ),
			Vector( 256, -1760, 1 ),
			Vector( -640, 1088, 1 ),
			Vector( 1312, -1024, 1 ),
			Vector( -96, -864, 1 )
		]
	}
}
level.survivalCratePoints[ "mp_lf_stacks" ] <- SurvivalCratePoints_mp_lf_stacks

function SurvivalCratePoints_mp_lf_township()
{
	return {
		items = [
			Vector( -896, 64, 9 ),
			Vector( 160, 448, 1 ),
			Vector( -896, -1312, 1 ),
			Vector( -256, -288, 1 ),
			Vector( -544, -864, 1 ),
			Vector( -544, -1728, 1 ),
			Vector( 224, -512, 8 ),
			Vector( 1088, -1760, 1 ),
			Vector( 1088, -960, 1 ),
			Vector( 544, 192, 8 ),
			Vector( 1056, -160, 2 ),
			Vector( 1248, 288, 2 ),
			Vector( 1088, 992, 1 ),
			Vector( 544, 960, 11 ),
			Vector( 992, 1600, 1 ),
			Vector( 1120, 2112, 1 ),
			Vector( 704, 2048, 265 ),
			Vector( 416, 1792, 129 ),
			Vector( 416, 2240, 8 ),
			Vector( -384, 2048, 1 ),
			Vector( -128, 1152, 1 ),
			Vector( -672, 2112, 1 ),
			Vector( -544, 1536, 1 ),
			Vector( -640, 736, 1 )
		]
		life = [
			Vector( 416, -96, 8 ),
			Vector( 1376, 2112, 1 ),
			Vector( 1248, -1440, 1 ),
			Vector( -672, -1152, 1 ),
			Vector( 32, 1728, 129 ),
			Vector( -896, 320, 8 ),
			Vector( 1248, -448, 6 ),
			Vector( 832, 896, 14 ),
			Vector( 416, -704, 1 ),
			Vector( -544, -416, 1 ),
			Vector( 288, 1088, 1 ),
			Vector( -256, 736, 1 )
		]
	}
}
level.survivalCratePoints[ "mp_lf_township" ] <- SurvivalCratePoints_mp_lf_township

function SurvivalCratePoints_mp_lf_traffic()
{
	return {
		items = [
			Vector( -384, 0, 6 ),
			Vector( -800, -640, 6 ),
			Vector( -256, -256, 6 ),
			Vector( -480, -1056, 35 ),
			Vector( -352, -1664, 4 ),
			Vector( -32, -1184, 5 ),
			Vector( -32, -1664, 20 ),
			Vector( 832, -1728, 4 ),
			Vector( 640, -992, 6 ),
			Vector( 1184, -1536, 5 ),
			Vector( 800, -320, 4 ),
			Vector( 864, 352, 12 ),
			Vector( 1152, 1056, 30 ),
			Vector( 672, 1408, 53 ),
			Vector( 832, 2080, 4 ),
			Vector( 480, 1152, 20 ),
			Vector( 480, 2080, 5 ),
			Vector( 128, 1376, 22 ),
			Vector( -256, 1952, 5 ),
			Vector( -32, 800, 12 ),
			Vector( -416, 1536, 13 ),
			Vector( -672, 1920, 4 ),
			Vector( -576, 832, 17 ),
			Vector( -160, 256, 6 )
		]
		life = [
			Vector( 96, 160, 9 ),
			Vector( 1088, 2048, 4 ),
			Vector( -640, -1248, 4 ),
			Vector( -672, 2176, 11 ),
			Vector( 1216, -1280, 6 ),
			Vector( 608, 736, 4 ),
			Vector( 1056, -160, 5 ),
			Vector( -384, 1248, 20 ),
			Vector( 704, -640, 9 ),
			Vector( 576, -1664, 49 ),
			Vector( -544, 320, 4 ),
			Vector( 1120, 480, 12 )
		]
	}
}
level.survivalCratePoints[ "mp_lf_traffic" ] <- SurvivalCratePoints_mp_lf_traffic

function SurvivalCratePoints_mp_lf_uma()
{
	return {
		items = [
			Vector( -448, 64, 15 ),
			Vector( -704, -608, 160 ),
			Vector( -704, -1024, 160 ),
			Vector( -320, -1120, 34 ),
			Vector( -416, -1536, 160 ),
			Vector( 64, -1088, 21 ),
			Vector( 320, -1728, 19 ),
			Vector( 576, -960, 4 ),
			Vector( 1120, -1728, 9 ),
			Vector( 1216, -1120, 9 ),
			Vector( 1056, -736, 136 ),
			Vector( 896, 160, 4 ),
			Vector( 1344, 384, 8 ),
			Vector( 352, 256, 5 ),
			Vector( 1152, 1568, 136 ),
			Vector( 640, 800, 7 ),
			Vector( 1088, 2176, 7 ),
			Vector( 416, 1792, 11 ),
			Vector( 64, 1984, 10 ),
			Vector( -448, 1984, 160 ),
			Vector( -320, 1312, 20 ),
			Vector( -672, 1280, 160 ),
			Vector( -384, 704, 14 ),
			Vector( -704, 640, 160 )
		]
		life = [
			Vector( 576, 512, 19 ),
			Vector( -704, -1280, 160 ),
			Vector( 704, 2144, 9 ),
			Vector( -704, 1536, 160 ),
			Vector( 1152, -992, 136 ),
			Vector( -608, 96, 160 ),
			Vector( 192, -800, 51 ),
			Vector( 576, 1056, 136 ),
			Vector( 192, 1632, 4 ),
			Vector( 928, -448, 137 ),
			Vector( 576, -1728, 53 ),
			Vector( -704, 1024, 160 )
		]
	}
}
level.survivalCratePoints[ "mp_lf_uma" ] <- SurvivalCratePoints_mp_lf_uma

function SurvivalCratePoints_mp_mia()
{
	return {
		items = [
			Vector( -352, 3776, -320 ),
			Vector( -860, 2301, -291 ),
			Vector( -1741, 1292, -194 ),
			Vector( -31, 1194, -212 ),
			Vector( 995, 135, -136 ),
			Vector( 1339, 1773, -88 ),
			Vector( 2345, 664, -194 ),
			Vector( 2872, -212, -351 ),
			Vector( 2256, 1852, -219 ),
			Vector( 4373, 865, -294 ),
			Vector( 3265, 1916, -285 ),
			Vector( 2496, 3104, -320 ),
			Vector( 2688, 4192, -319 ),
			Vector( 3027, 5244, -299 ),
			Vector( 3985, 6735, -214 ),
			Vector( 2474, 6256, -255 ),
			Vector( 827, 5784, -61 ),
			Vector( 507, 7088, 67 ),
			Vector( -227, 7675, 74 ),
			Vector( -872, 6600, -177 ),
			Vector( -154, 5396, -231 ),
			Vector( -2206, 6382, -184 ),
			Vector( -948, 5091, -291 ),
			Vector( -1976, 5543, -245 )
		]
		life = [
			Vector( -440, 3368, -320 ),
			Vector( 3710, 5584, -322 ),
			Vector( 3416, 1280, -253 ),
			Vector( 336, 5966, -102 ),
			Vector( -2046, 5971, -230 ),
			Vector( -1793, 1801, -203 ),
			Vector( 1447, 382, -80 ),
			Vector( 2816, 2800, -304 ),
			Vector( -1165, 5476, -287 ),
			Vector( 2490, 5611, -284 ),
			Vector( -405, 1506, -250 ),
			Vector( 1399, 1235, -89 )
		]
	}
}
level.survivalCratePoints[ "mp_mia" ] <- SurvivalCratePoints_mp_mia

function SurvivalCratePoints_mp_nest2()
{
	return {
		items = [
			Vector( -2064, -320, 0 ),
			Vector( -2080, -1808, 0 ),
			Vector( -2737, -2694, -2 ),
			Vector( -688, -1184, 0 ),
			Vector( -1632, -3504, 0 ),
			Vector( -544, -2976, 0 ),
			Vector( 96, -4192, 2 ),
			Vector( 656, -2896, -2 ),
			Vector( 760, -1328, 8 ),
			Vector( 2048, -1872, -224 ),
			Vector( 3392, -2832, 8 ),
			Vector( 3456, -1152, 7 ),
			Vector( 2672, -472, 16 ),
			Vector( 3232, 576, -23 ),
			Vector( 2672, 1664, -8 ),
			Vector( 3280, 2704, 50 ),
			Vector( 2055, 3064, 128 ),
			Vector( 816, 1856, 128 ),
			Vector( 896, 3632, 128 ),
			Vector( -256, 1968, -192 ),
			Vector( -16, 448, 0 ),
			Vector( -1792, 3216, -66 ),
			Vector( -2576, 1728, -60 ),
			Vector( -3072, 48, 0 )
		]
		life = [
			Vector( -128, 848, 0 ),
			Vector( 2880, -2576, 8 ),
			Vector( -1944, -2672, 0 ),
			Vector( 3280, 3072, 178 ),
			Vector( -1376, 2976, -64 ),
			Vector( -2480, -336, 0 ),
			Vector( 3150, -717, 8 ),
			Vector( 843, 3143, 128 ),
			Vector( -48, -3792, 2 ),
			Vector( 2240, 1584, -48 ),
			Vector( -3024, 1600, -64 ),
			Vector( 192, -1440, 0 )
		]
	}
}
level.survivalCratePoints[ "mp_nest2" ] <- SurvivalCratePoints_mp_nest2

function SurvivalCratePoints_mp_o2()
{
	return {
		items = [
			Vector( -2277, -397, -16 ),
			Vector( -3456, -896, -10 ),
			Vector( -2560, -1792, -13 ),
			Vector( -1344, -2752, -8 ),
			Vector( -685, -1397, 16 ),
			Vector( 96, -2592, -15 ),
			Vector( 1152, -3200, -34 ),
			Vector( 2654, -3265, -33 ),
			Vector( 2432, -1920, -16 ),
			Vector( 1024, -896, -9 ),
			Vector( 1994, -894, -16 ),
			Vector( -516, 124, 0 ),
			Vector( 2360, 256, -100 ),
			Vector( 928, 928, -133 ),
			Vector( 1792, 2032, -56 ),
			Vector( 51, 2512, -32 ),
			Vector( -474, 3755, -42 ),
			Vector( -1054, 1985, -80 ),
			Vector( -1792, 3072, -32 ),
			Vector( -3200, 3456, -11 ),
			Vector( -2452, 1536, -7 ),
			Vector( -3968, 2176, -6 ),
			Vector( -1628, 731, -56 ),
			Vector( -3456, 576, -24 )
		]
		life = [
			Vector( -120, 288, 0 ),
			Vector( 2304, -3072, -11 ),
			Vector( -3328, 2816, -6 ),
			Vector( -2432, -2176, -13 ),
			Vector( 1940, 1264, -64 ),
			Vector( -869, 3530, -40 ),
			Vector( -3072, 0, -20 ),
			Vector( 1486, -930, -16 ),
			Vector( 384, -2944, -8 ),
			Vector( -1472, 1920, -85 ),
			Vector( -876, -1332, 272 ),
			Vector( 576, 2176, -136 )
		]
	}
}
level.survivalCratePoints[ "mp_o2" ] <- SurvivalCratePoints_mp_o2

function SurvivalCratePoints_mp_outpost_207()
{
	return {
		items = [
			Vector( -1580, 373, -192 ),
			Vector( -53, 742, -328 ),
			Vector( -2716, -1029, -192 ),
			Vector( -1619, -750, -322 ),
			Vector( -541, -437, -320 ),
			Vector( 275, -769, -448 ),
			Vector( 1463, -1145, -448 ),
			Vector( 2508, -1041, -448 ),
			Vector( 1790, -56, -184 ),
			Vector( 4328, -352, -704 ),
			Vector( 2580, 743, -447 ),
			Vector( 3811, 1121, -448 ),
			Vector( 3190, 1660, -448 ),
			Vector( 1109, 1206, -256 ),
			Vector( 1772, 1718, -312 ),
			Vector( 3196, 2733, -330 ),
			Vector( 2161, 3208, -329 ),
			Vector( 610, 3117, -320 ),
			Vector( -298, 1686, -104 ),
			Vector( -1596, 2378, -192 ),
			Vector( -3392, 2496, -188 ),
			Vector( -1126, 1436, -56 ),
			Vector( -2410, 1323, -192 ),
			Vector( -3136, 960, -188 )
		]
		life = [
			Vector( -866, 811, -288 ),
			Vector( 4765, -619, -704 ),
			Vector( -2752, 1088, -192 ),
			Vector( -2217, -630, -320 ),
			Vector( 2322, 2823, -330 ),
			Vector( 2302, -1477, -432 ),
			Vector( 396, 2663, -320 ),
			Vector( 1289, -136, -184 ),
			Vector( -1431, 1895, -56 ),
			Vector( -57, -402, -448 ),
			Vector( 2930, 1159, -448 ),
			Vector( 580, 1610, -104 )
		]
	}
}
level.survivalCratePoints[ "mp_outpost_207" ] <- SurvivalCratePoints_mp_outpost_207

function SurvivalCratePoints_mp_overlook()
{
	return {
		items = [
			Vector( -2268, -1140, -136 ),
			Vector( -2320, -2446, -207 ),
			Vector( -523, -2026, 0 ),
			Vector( -667, -2769, -264 ),
			Vector( -885, -4255, -343 ),
			Vector( 338, -3374, -212 ),
			Vector( 615, -4896, -2 ),
			Vector( 705, -1489, -380 ),
			Vector( 2098, -3025, -171 ),
			Vector( 1702, -1557, 0 ),
			Vector( 2713, -2226, 4 ),
			Vector( 2744, -1147, 112 ),
			Vector( 3788, -481, 0 ),
			Vector( 2427, 101, -32 ),
			Vector( 3722, 1394, -174 ),
			Vector( 2281, 2479, -256 ),
			Vector( 808, -320, -1 ),
			Vector( 1244, 971, -256 ),
			Vector( 831, 2450, -256 ),
			Vector( -241, 1945, -256 ),
			Vector( -404, 853, 0 ),
			Vector( -1332, 2273, -253 ),
			Vector( -2051, 395, 4 ),
			Vector( -680, -549, 0 )
		]
		life = [
			Vector( 939, -1386, 0 ),
			Vector( 906, -5513, 0 ),
			Vector( 3646, 656, 64 ),
			Vector( -1134, 1831, -253 ),
			Vector( -1751, -2275, -192 ),
			Vector( 1326, 2372, -272 ),
			Vector( 3233, -1128, 128 ),
			Vector( -1901, 0, 0 ),
			Vector( -50, -3492, -264 ),
			Vector( 1900, 118, 0 ),
			Vector( 111, 276, 0 ),
			Vector( 2371, -2618, -160 )
		]
	}
}
level.survivalCratePoints[ "mp_overlook" ] <- SurvivalCratePoints_mp_overlook

function SurvivalCratePoints_mp_relic()
{
	return {
		items = [
			Vector( -2499, -3646, 520 ),
			Vector( -3525, -4305, 491 ),
			Vector( -833, -4535, 302 ),
			Vector( 102, -3828, 373 ),
			Vector( 2093, -5521, 128 ),
			Vector( 3219, -5755, 81 ),
			Vector( 1471, -4379, 131 ),
			Vector( 4155, -5468, 6 ),
			Vector( 2889, -4293, 53 ),
			Vector( 5410, -5049, 89 ),
			Vector( 5755, -3933, 83 ),
			Vector( 4332, -3400, 88 ),
			Vector( 3470, -2747, 113 ),
			Vector( 1387, -2776, 139 ),
			Vector( 1611, -1617, 184 ),
			Vector( -35, -1894, -219 ),
			Vector( -97, -2717, 409 ),
			Vector( -760, -2024, -214 ),
			Vector( -2669, -1810, 371 ),
			Vector( -4126, -1549, 358 ),
			Vector( -5448, -1995, 232 ),
			Vector( -1625, -2992, 15 ),
			Vector( -3514, -3059, 489 ),
			Vector( -5173, -3002, 300 )
		]
		life = [
			Vector( 376, -4128, 323 ),
			Vector( -4689, -2337, 341 ),
			Vector( 4894, -3675, 111 ),
			Vector( 3071, -5333, 94 ),
			Vector( -2067, -4236, 302 ),
			Vector( 2546, -3075, 139 ),
			Vector( 874, -2469, 152 ),
			Vector( -2527, -2485, 442 ),
			Vector( 1902, -5020, 128 ),
			Vector( 4630, -5465, 19 ),
			Vector( -3908, -3585, 485 ),
			Vector( -1280, -2786, -57 )
		]
	}
}
level.survivalCratePoints[ "mp_relic" ] <- SurvivalCratePoints_mp_relic

function SurvivalCratePoints_mp_relic02()
{
	return {
		items = [
			Vector( -5280, -3552, 339 ),
			Vector( -3968, -3728, 478 ),
			Vector( -2688, -3632, 508 ),
			Vector( -3520, -4624, 479 ),
			Vector( -1600, -4400, 193 ),
			Vector( -64, -3872, 368 ),
			Vector( 2016, -6064, 132 ),
			Vector( 3808, -5520, 32 ),
			Vector( 2176, -4544, 99 ),
			Vector( 5568, -5104, 83 ),
			Vector( 3648, -4320, 31 ),
			Vector( 4608, -3376, 99 ),
			Vector( 3392, -2960, 141 ),
			Vector( 1632, -3104, 130 ),
			Vector( 1824, -1760, 6 ),
			Vector( 64, -2720, 405 ),
			Vector( -192, -2080, -229 ),
			Vector( -1088, -2624, 546 ),
			Vector( -3520, -1536, 406 ),
			Vector( -2240, -2624, 460 ),
			Vector( -4352, -2176, 360 ),
			Vector( -5536, -2144, 254 ),
			Vector( -3328, -2976, 494 ),
			Vector( -1600, -3360, 16 )
		]
		life = [
			Vector( 64, -4368, 303 ),
			Vector( -5184, -2400, 280 ),
			Vector( 5120, -4640, 126 ),
			Vector( -2304, -4416, 330 ),
			Vector( 3872, -3328, 59 ),
			Vector( -1728, -2976, 37 ),
			Vector( 2400, -5856, 113 ),
			Vector( 2336, -2400, 125 ),
			Vector( 3520, -5232, 32 ),
			Vector( 355, -2317, 452 ),
			Vector( -4416, -3920, 396 ),
			Vector( -2752, -2560, 482 )
		]
	}
}
level.survivalCratePoints[ "mp_relic02" ] <- SurvivalCratePoints_mp_relic02

function SurvivalCratePoints_mp_rise()
{
	return {
		items = [
			Vector( -7430, -221, 739 ),
			Vector( -6028, -181, 740 ),
			Vector( -4064, -224, 378 ),
			Vector( -6128, -1400, 740 ),
			Vector( -5168, -1216, 382 ),
			Vector( -2801, -722, 384 ),
			Vector( -3055, -1659, 384 ),
			Vector( -1561, -1120, 364 ),
			Vector( -341, -405, 250 ),
			Vector( -645, 411, 256 ),
			Vector( 1068, -782, 256 ),
			Vector( 2110, -228, 245 ),
			Vector( 676, 566, 262 ),
			Vector( 3230, 762, 144 ),
			Vector( 3660, 1948, 87 ),
			Vector( 2376, 1729, 72 ),
			Vector( 3504, 3661, 179 ),
			Vector( 2427, 2901, 3 ),
			Vector( 731, 1742, 141 ),
			Vector( 1432, 2432, 6 ),
			Vector( 2448, 3770, 740 ),
			Vector( -486, 1413, 251 ),
			Vector( -1665, 864, 275 ),
			Vector( -3242, 1020, 320 )
		]
		life = [
			Vector( -664, 912, 544 ),
			Vector( -6392, -744, 740 ),
			Vector( 2034, 2783, 8 ),
			Vector( -2729, -1166, 384 ),
			Vector( 2890, 536, 146 ),
			Vector( -2480, 1152, 320 ),
			Vector( -1165, -358, 232 ),
			Vector( -3617, 73, 384 ),
			Vector( 365, 1555, 183 ),
			Vector( 1327, -346, 264 ),
			Vector( 3382, 1659, 71 ),
			Vector( -4675, -1057, 384 )
		]
	}
}
level.survivalCratePoints[ "mp_rise" ] <- SurvivalCratePoints_mp_rise

function SurvivalCratePoints_mp_runoff()
{
	return {
		items = [
			Vector( -1470, -1177, 408 ),
			Vector( -2268, -2148, 256 ),
			Vector( -2124, -4313, 0 ),
			Vector( -1102, -2830, -3 ),
			Vector( -658, -4517, 14 ),
			Vector( -371, -3645, 266 ),
			Vector( 758, -5368, 14 ),
			Vector( -225, -1453, 18 ),
			Vector( 767, -4155, -7 ),
			Vector( 253, -2157, 256 ),
			Vector( 883, -3103, 256 ),
			Vector( 1348, -1843, 256 ),
			Vector( 866, -591, 80 ),
			Vector( 775, -2, 256 ),
			Vector( 664, 1026, 80 ),
			Vector( 723, 2875, 1 ),
			Vector( -297, 837, 256 ),
			Vector( -360, 3352, 13 ),
			Vector( -397, 2028, -3 ),
			Vector( -1564, 3366, 8 ),
			Vector( -666, -311, 256 ),
			Vector( -1748, 1633, -8 ),
			Vector( -1618, 835, 264 ),
			Vector( -2184, -160, 256 )
		]
		life = [
			Vector( -696, -1481, 256 ),
			Vector( -1473, 2803, 12 ),
			Vector( 703, -4691, -4 ),
			Vector( -1388, -4239, -2 ),
			Vector( 293, 1124, 256 ),
			Vector( -1840, -403, 256 ),
			Vector( 935, -1718, 256 ),
			Vector( 279, -3188, 256 ),
			Vector( -1809, -2296, 256 ),
			Vector( -1203, 1108, 266 ),
			Vector( 311, -106, 254 ),
			Vector( 316, 2860, 0 )
		]
	}
}
level.survivalCratePoints[ "mp_runoff" ] <- SurvivalCratePoints_mp_runoff

function SurvivalCratePoints_mp_sandtrap()
{
	return {
		items = [
			Vector( -4947, -2235, 0 ),
			Vector( -3987, -3050, 0 ),
			Vector( -3680, -5189, -256 ),
			Vector( -2559, -4073, 5 ),
			Vector( -2438, -7311, -256 ),
			Vector( -486, -7945, -256 ),
			Vector( -1033, -5409, 64 ),
			Vector( -247, -6427, -52 ),
			Vector( -392, -4133, -32 ),
			Vector( 168, -2995, 224 ),
			Vector( -1724, -1765, 140 ),
			Vector( -21, -1191, -128 ),
			Vector( -61, 368, 115 ),
			Vector( -770, 1960, 0 ),
			Vector( -1695, 676, 0 ),
			Vector( -1351, 4065, -131 ),
			Vector( -2874, 4059, -126 ),
			Vector( -2784, 551, 144 ),
			Vector( -3619, 2135, -128 ),
			Vector( -3805, 1214, 160 ),
			Vector( -5373, 2543, -255 ),
			Vector( -6329, 1615, -256 ),
			Vector( -4865, 358, 0 ),
			Vector( -4281, -1110, 0 )
		]
		life = [
			Vector( -2084, -1649, 1 ),
			Vector( -491, -7339, -249 ),
			Vector( -2268, 4074, -126 ),
			Vector( -4418, 1083, 160 ),
			Vector( -3181, -4103, 7 ),
			Vector( -840, 1095, 0 ),
			Vector( -912, -4206, -64 ),
			Vector( -2404, 680, 0 ),
			Vector( -4757, -1772, 0 ),
			Vector( -2475, -6878, -255 ),
			Vector( -73, -1625, -39 ),
			Vector( -6334, 2016, -256 )
		]
	}
}
level.survivalCratePoints[ "mp_sandtrap" ] <- SurvivalCratePoints_mp_sandtrap

function SurvivalCratePoints_mp_smugglers_cove()
{
	return {
		items = [
			Vector( -5949, -4191, -1 ),
			Vector( -5272, -5638, -19 ),
			Vector( -3111, -5383, -12 ),
			Vector( -4083, -6831, -19 ),
			Vector( -2087, -7523, -5 ),
			Vector( -1191, -4600, -8 ),
			Vector( -755, -2912, -16 ),
			Vector( -145, -7402, -13 ),
			Vector( 635, -5833, -10 ),
			Vector( 1947, -7038, -13 ),
			Vector( 2497, -4970, -16 ),
			Vector( 876, -3629, 168 ),
			Vector( 1139, -1937, 116 ),
			Vector( 2307, -645, 189 ),
			Vector( 1293, -212, 312 ),
			Vector( 2467, 1273, 304 ),
			Vector( -222, -1197, -18 ),
			Vector( 424, 1261, 375 ),
			Vector( 395, 2863, 336 ),
			Vector( -1308, 1964, 344 ),
			Vector( -1156, 462, 334 ),
			Vector( -2352, 2796, 352 ),
			Vector( -2704, 1494, 344 ),
			Vector( -2681, -825, 482 )
		]
		life = [
			Vector( 15, -1492, 116 ),
			Vector( -4282, -6218, -19 ),
			Vector( 1459, -6177, -13 ),
			Vector( -2330, 2179, 344 ),
			Vector( 2071, 1049, 304 ),
			Vector( 1381, -3700, 168 ),
			Vector( -5649, -4618, -19 ),
			Vector( -1567, -4456, 31 ),
			Vector( -2165, -192, 260 ),
			Vector( 1828, -1053, 175 ),
			Vector( -1430, -7409, -4 ),
			Vector( -34, 1835, 97 )
		]
	}
}
level.survivalCratePoints[ "mp_smugglers_cove" ] <- SurvivalCratePoints_mp_smugglers_cove

function SurvivalCratePoints_mp_switchback()
{
	return {
		items = [
			Vector( -1824, 216, 256 ),
			Vector( -3199, -579, 256 ),
			Vector( -432, 288, 392 ),
			Vector( -864, -528, 256 ),
			Vector( -1418, -1202, -132 ),
			Vector( 401, -1442, -128 ),
			Vector( 616, -544, 256 ),
			Vector( 2030, -1334, 243 ),
			Vector( 2287, -1370, 522 ),
			Vector( 2871, -1682, 98 ),
			Vector( 2066, -154, 528 ),
			Vector( 3690, 230, 834 ),
			Vector( 1477, 754, 512 ),
			Vector( 2930, 919, 832 ),
			Vector( 4301, 1485, 840 ),
			Vector( 1752, 1632, 916 ),
			Vector( 2962, 2647, 912 ),
			Vector( 1824, 2584, 879 ),
			Vector( 363, 3257, 1408 ),
			Vector( 7, 1789, 640 ),
			Vector( -928, 2352, 706 ),
			Vector( -2304, 2384, 1056 ),
			Vector( -3280, 2496, 704 ),
			Vector( -1718, 1579, 638 )
		]
		life = [
			Vector( 128, -616, 392 ),
			Vector( 3680, 1506, 832 ),
			Vector( -2600, 2336, 904 ),
			Vector( 2383, -1546, 98 ),
			Vector( -2831, -247, 256 ),
			Vector( -770, 2744, 840 ),
			Vector( 1305, 2438, 776 ),
			Vector( -928, -1040, -126 ),
			Vector( 1904, 640, 576 ),
			Vector( -1304, 904, 640 ),
			Vector( 936, -640, 392 ),
			Vector( 272, 2131, 640 )
		]
	}
}
level.survivalCratePoints[ "mp_switchback" ] <- SurvivalCratePoints_mp_switchback

function SurvivalCratePoints_mp_thaw()
{
	return {
		items = [
			Vector( -1792, -2992, -554 ),
			Vector( -1216, -2416, -540 ),
			Vector( -768, -4368, -244 ),
			Vector( 160, -4016, -226 ),
			Vector( 341, -3124, -264 ),
			Vector( 2304, -3984, -285 ),
			Vector( 1472, -1808, -231 ),
			Vector( 2656, -3248, -328 ),
			Vector( 3328, -2096, -366 ),
			Vector( 2912, -912, -251 ),
			Vector( 4032, 16, -404 ),
			Vector( 1536, -192, -220 ),
			Vector( 2304, 928, -283 ),
			Vector( 2144, 1952, -331 ),
			Vector( 1184, 704, -254 ),
			Vector( 1024, 2752, -355 ),
			Vector( 96, 1376, -325 ),
			Vector( -448, 2752, -386 ),
			Vector( -416, 1344, 0 ),
			Vector( -2496, 3136, -472 ),
			Vector( 192, -128, -220 ),
			Vector( -1728, 1568, -349 ),
			Vector( -960, 352, -287 ),
			Vector( -2368, -496, -456 )
		]
		life = [
			Vector( -320, -224, -203 ),
			Vector( -2016, 2880, -444 ),
			Vector( 1984, -4464, -223 ),
			Vector( 3808, -720, -424 ),
			Vector( -1248, -4080, -348 ),
			Vector( 1856, 704, -258 ),
			Vector( -1984, -848, -399 ),
			Vector( -448, 1216, -320 ),
			Vector( 960, -2864, -255 ),
			Vector( 2912, -2160, -387 ),
			Vector( -1504, -2128, -518 ),
			Vector( -224, 2368, -356 )
		]
	}
}
level.survivalCratePoints[ "mp_thaw" ] <- SurvivalCratePoints_mp_thaw

function SurvivalCratePoints_mp_training_ground()
{
	return {
		items = [
			Vector( -952, -232, 64 ),
			Vector( -3328, -1536, -60 ),
			Vector( -2176, -1920, -15 ),
			Vector( -3328, -3328, 21 ),
			Vector( -1453, -3141, 8 ),
			Vector( -179, -3603, 9 ),
			Vector( -96, -1568, 8 ),
			Vector( 1507, -3185, 8 ),
			Vector( 1280, -1792, -4 ),
			Vector( 2720, -3376, 4 ),
			Vector( 2560, -2048, -27 ),
			Vector( 2688, -384, 64 ),
			Vector( 887, 27, -72 ),
			Vector( 3072, 1536, -59 ),
			Vector( 3328, 3072, -16 ),
			Vector( 1472, 1664, 0 ),
			Vector( 1632, 3152, 4 ),
			Vector( 195, 3564, 9 ),
			Vector( -66, 1564, 8 ),
			Vector( -1410, 3306, 4 ),
			Vector( -2720, 3376, 4 ),
			Vector( -1424, 1376, 4 ),
			Vector( -2560, 2304, -32 ),
			Vector( -2560, 512, 64 )
		]
		life = [
			Vector( 128, -432, -72 ),
			Vector( 2816, 2560, 4 ),
			Vector( -2051, 3123, 4 ),
			Vector( -2856, -2909, -44 ),
			Vector( 2048, -3200, 4 ),
			Vector( -128, -2944, 136 ),
			Vector( -2176, 896, -3 ),
			Vector( 2176, -1408, -1 ),
			Vector( 640, 3200, -24 ),
			Vector( 2304, 512, 64 ),
			Vector( -2176, -1408, -42 ),
			Vector( -384, 1920, 3 )
		]
	}
}
level.survivalCratePoints[ "mp_training_ground" ] <- SurvivalCratePoints_mp_training_ground

function SurvivalCratePoints_mp_wargames()
{
	return {
		items = [
			Vector( -3226, 214, 36 ),
			Vector( -4639, -325, -128 ),
			Vector( -3604, -1077, -128 ),
			Vector( -1948, -838, -128 ),
			Vector( -2460, -2696, -128 ),
			Vector( -1066, -2791, -256 ),
			Vector( -532, -1308, 64 ),
			Vector( 198, -2547, -128 ),
			Vector( -752, 208, -24 ),
			Vector( 1278, -1402, 40 ),
			Vector( 1891, -227, -128 ),
			Vector( 798, 53, -128 ),
			Vector( 2947, 1008, -128 ),
			Vector( 1470, 1224, -128 ),
			Vector( 2193, 2734, -128 ),
			Vector( 395, 1578, -128 ),
			Vector( 903, 2719, -128 ),
			Vector( -946, 1662, -128 ),
			Vector( -1028, 3363, -256 ),
			Vector( -2142, 2822, -192 ),
			Vector( -3757, 2394, -134 ),
			Vector( -2685, 1405, 114 ),
			Vector( -1974, 829, -133 ),
			Vector( -4558, 1019, -128 )
		]
		life = [
			Vector( -1253, 341, -24 ),
			Vector( 2111, 2153, -128 ),
			Vector( -259, -2703, -128 ),
			Vector( -3413, -604, -128 ),
			Vector( -2841, 2742, -128 ),
			Vector( 1779, -461, 42 ),
			Vector( -1776, -2083, -128 ),
			Vector( -943, 2617, -192 ),
			Vector( -4289, 1449, -128 ),
			Vector( 561, 1145, -128 ),
			Vector( -220, -1202, -128 ),
			Vector( -2738, 988, 112 )
		]
	}
}
level.survivalCratePoints[ "mp_wargames" ] <- SurvivalCratePoints_mp_wargames

function SurvivalCratePoints_mp_zone_18()
{
	return {
		items = [
			Vector( -1409, -1398, 455 ),
			Vector( -2500, -1968, 296 ),
			Vector( -2539, -2876, 464 ),
			Vector( -1234, -2576, 456 ),
			Vector( -2044, -4098, 337 ),
			Vector( -344, -1939, 592 ),
			Vector( -200, -4271, 357 ),
			Vector( 307, -3192, 712 ),
			Vector( 1153, -3237, 544 ),
			Vector( 2221, -4049, 400 ),
			Vector( 812, -1834, 447 ),
			Vector( 1972, -2434, 309 ),
			Vector( 2812, -1749, 456 ),
			Vector( 1810, -975, 456 ),
			Vector( 2514, 179, 460 ),
			Vector( 990, -61, 600 ),
			Vector( 2469, 2242, 448 ),
			Vector( 1386, 1649, 320 ),
			Vector( -349, 1626, 320 ),
			Vector( -325, -290, 594 ),
			Vector( -1972, 1726, 320 ),
			Vector( -1284, -96, 480 ),
			Vector( -2663, 186, 448 ),
			Vector( -2641, -1278, 296 )
		]
		life = [
			Vector( 537, -1794, 633 ),
			Vector( 2412, 1422, 448 ),
			Vector( -2408, 1269, 320 ),
			Vector( 2052, -3586, 421 ),
			Vector( -1652, -3874, 337 ),
			Vector( -2398, -1140, 456 ),
			Vector( 2527, -1363, 456 ),
			Vector( -13, 1370, 320 ),
			Vector( 594, -3421, 544 ),
			Vector( 1206, -455, 600 ),
			Vector( -887, -94, 594 ),
			Vector( -1343, -2138, 456 )
		]
	}
}
level.survivalCratePoints[ "mp_zone_18" ] <- SurvivalCratePoints_mp_zone_18
