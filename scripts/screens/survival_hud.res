// Survival's part of the cockpit's HUD, which is warped with it (client/cl_gamemode_survival_hud.nut and
// client/cl_gamemode_survival_ring.nut).
//   - Under the minimap, the closing ring's countdown, hung on it as Frontier Defense's harvester health bar is
//     (GeneratorHealthBar in base_hud.res) and as wide as the minimap's frame (the 118 units that show of MinimapFG's
//     166). It is Defuse's: a stopwatch on a dark strip that fades, what the countdown is to, and the time.
//   - Above the score panel, the teammates: a row each (two for a team of three, the first one the lower) on a strip that
//     fades, with the teammate's state as an icon, his name, and under it his health or the time until he respawns. At
//     the end of the row, the Titan he can call or is building, with the time until it is ready under it.
// An offset of a pinned element goes away from the corner of the sibling it is pinned to.
survival_hud.res
{
	SurvivalRingTimerBG
	{
		ControlName				ImagePanel
		xpos					0
		ypos					-2
		zpos					999
		wide					118
		tall					18
		visible					0
		image					HUD/notification_bg_black
		scaleImage				1
		drawColor				"255 255 255 255"

		pin_to_sibling				Minimap
		pin_corner_to_sibling		4
		pin_to_sibling_corner		6
	}

	SurvivalRingTimerIcon
	{
		ControlName				ImagePanel
		xpos					-2
		ypos					-1
		zpos					1000
		wide					16
		tall					16
		visible					0
		image					HUD/stopwatch_icon
		scaleImage				1
		drawColor				"255 255 255 255"

		pin_to_sibling				SurvivalRingTimerBG
		pin_corner_to_sibling		0
		pin_to_sibling_corner		0
	}

	SurvivalRingTimerLabel
	{
		ControlName				Label
		xpos					2
		zpos					1000
		wide					400
		tall					16
		visible					0
		font					HudFontSmall
		labelText				""
		textAlignment			west
		auto_wide_tocontents	1
		allCaps					1
		fgcolor_override		"152 189 215 255"

		pin_to_sibling				SurvivalRingTimerIcon
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	SurvivalRingTimerText
	{
		ControlName				Label
		xpos					4
		zpos					1000
		wide					400
		tall					16
		visible					0
		font					HudFontMedSmall
		labelText				""
		textAlignment			west
		auto_wide_tocontents	1
		allCaps					1
		fgcolor_override		"255 255 255 255"

		pin_to_sibling				SurvivalRingTimerLabel
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	SurvivalTeamMemberBG_0
	{
		ControlName				ImagePanel
		xpos					-6
		ypos					16
		zpos					999
		wide					135
		tall					29
		visible					0
		image					HUD/notification_bg_black
		scaleImage				1
		drawColor				"255 255 255 255"

		pin_to_sibling				GameInfoBG
		pin_corner_to_sibling		2
		pin_to_sibling_corner		0
	}

	SurvivalTeamMemberIcon_0
	{
		ControlName				ImagePanel
		xpos					-2
		ypos					-3
		zpos					1000
		wide					23
		tall					23
		visible					0
		image					../ui/icon_status_pilot_friendly
		scaleImage				1
		drawColor				"255 255 255 255"

		pin_to_sibling				SurvivalTeamMemberBG_0
		pin_corner_to_sibling		0
		pin_to_sibling_corner		0
	}

	SurvivalTeamMemberDeadIcon_0
	{
		ControlName				ImagePanel
		zpos					1000
		wide					23
		tall					23
		visible					0
		image					../ui/icon_status_dead
		scaleImage				1
		drawColor				"255 255 255 255"

		pin_to_sibling				SurvivalTeamMemberIcon_0
		pin_corner_to_sibling		8
		pin_to_sibling_corner		8
	}

	SurvivalTeamMemberLabel_0
	{
		ControlName				Label
		xpos					4
		ypos					1
		zpos					1000
		wide					400
		tall					14
		visible					0
		font					HudFontMedSmall
		labelText				""
		textAlignment			west
		auto_wide_tocontents	1
		fgcolor_override		"255 255 255 255"

		pin_to_sibling				SurvivalTeamMemberIcon_0
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	SurvivalTeamMemberInfo_0
	{
		ControlName				Label
		zpos					1000
		wide					400
		tall					13
		visible					0
		font					HudFontMedSmall
		labelText				""
		textAlignment			west
		auto_wide_tocontents	1
		fgcolor_override		"255 255 255 255"

		pin_to_sibling				SurvivalTeamMemberLabel_0
		pin_corner_to_sibling		0
		pin_to_sibling_corner		2
	}

	SurvivalTeamMemberTitanIcon_0
	{
		ControlName				ImagePanel
		xpos					-14
		ypos					-3
		zpos					1000
		wide					17
		tall					17
		visible					0
		image					../ui/icon_status_titan_friendly
		scaleImage				1
		drawColor				"255 255 255 255"

		pin_to_sibling				SurvivalTeamMemberBG_0
		pin_corner_to_sibling		1
		pin_to_sibling_corner		1
	}

	SurvivalTeamMemberTitanTime_0
	{
		ControlName				Label
		ypos					-2
		zpos					1000
		wide					33
		tall					10
		visible					0
		font					HudFontSmall
		labelText				""
		textAlignment			center
		fgcolor_override		"152 189 215 255"

		pin_to_sibling				SurvivalTeamMemberTitanIcon_0
		pin_corner_to_sibling		4
		pin_to_sibling_corner		6
	}

	SurvivalTeamMemberBG_1
	{
		ControlName				ImagePanel
		ypos					4
		zpos					999
		wide					135
		tall					29
		visible					0
		image					HUD/notification_bg_black
		scaleImage				1
		drawColor				"255 255 255 255"

		pin_to_sibling				SurvivalTeamMemberBG_0
		pin_corner_to_sibling		2
		pin_to_sibling_corner		0
	}

	SurvivalTeamMemberIcon_1
	{
		ControlName				ImagePanel
		xpos					-2
		ypos					-3
		zpos					1000
		wide					23
		tall					23
		visible					0
		image					../ui/icon_status_pilot_friendly
		scaleImage				1
		drawColor				"255 255 255 255"

		pin_to_sibling				SurvivalTeamMemberBG_1
		pin_corner_to_sibling		0
		pin_to_sibling_corner		0
	}

	SurvivalTeamMemberDeadIcon_1
	{
		ControlName				ImagePanel
		zpos					1000
		wide					23
		tall					23
		visible					0
		image					../ui/icon_status_dead
		scaleImage				1
		drawColor				"255 255 255 255"

		pin_to_sibling				SurvivalTeamMemberIcon_1
		pin_corner_to_sibling		8
		pin_to_sibling_corner		8
	}

	SurvivalTeamMemberLabel_1
	{
		ControlName				Label
		xpos					4
		ypos					1
		zpos					1000
		wide					400
		tall					14
		visible					0
		font					HudFontMedSmall
		labelText				""
		textAlignment			west
		auto_wide_tocontents	1
		fgcolor_override		"255 255 255 255"

		pin_to_sibling				SurvivalTeamMemberIcon_1
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	SurvivalTeamMemberInfo_1
	{
		ControlName				Label
		zpos					1000
		wide					400
		tall					13
		visible					0
		font					HudFontMedSmall
		labelText				""
		textAlignment			west
		auto_wide_tocontents	1
		fgcolor_override		"255 255 255 255"

		pin_to_sibling				SurvivalTeamMemberLabel_1
		pin_corner_to_sibling		0
		pin_to_sibling_corner		2
	}

	SurvivalTeamMemberTitanIcon_1
	{
		ControlName				ImagePanel
		xpos					-14
		ypos					-3
		zpos					1000
		wide					17
		tall					17
		visible					0
		image					../ui/icon_status_titan_friendly
		scaleImage				1
		drawColor				"255 255 255 255"

		pin_to_sibling				SurvivalTeamMemberBG_1
		pin_corner_to_sibling		1
		pin_to_sibling_corner		1
	}

	SurvivalTeamMemberTitanTime_1
	{
		ControlName				Label
		ypos					-2
		zpos					1000
		wide					33
		tall					10
		visible					0
		font					HudFontSmall
		labelText				""
		textAlignment			center
		fgcolor_override		"152 189 215 255"

		pin_to_sibling				SurvivalTeamMemberTitanIcon_1
		pin_corner_to_sibling		4
		pin_to_sibling_corner		6
	}
}
