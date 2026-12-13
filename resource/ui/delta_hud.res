Resource/UI/delta_hud.res
{
	// Survival (cl_gamemode_survival_hud.nut): at the top right, under the game's version, three dark chips side by side:
	// the players the local player has killed after a skull, the teams left, and the survivors left before the scoreboard's
	// Pilot icon. They are flat; the rest of Survival's HUD is the cockpit's (scripts/screens/survival_hud.res).
	// An offset of a pinned element goes away from the corner of the sibling it is pinned to. An image does not pin to the
	// safe area here, a label does: the survivors' number is where the chips hang.
	SurvivalAlivePilotLabel
	{
		ControlName				Label
		xpos					-25
		ypos					-14
		zpos					1000
		wide					24
		tall					23
		visible					0
		font					HudFontMed
		labelText				""
		textAlignment			east
		fgcolor_override		"255 255 255 255"

		pin_to_sibling				SafeArea
		pin_corner_to_sibling		1
		pin_to_sibling_corner		1
	}

	SurvivalAlivePilotBG
	{
		ControlName				ImagePanel
		xpos					25
		zpos					999
		wide					52
		tall					23
		visible					0
		image					HUD/white
		scaleImage				1
		drawColor				"0 0 0 140"

		pin_to_sibling				SurvivalAlivePilotLabel
		pin_corner_to_sibling		1
		pin_to_sibling_corner		1
	}

	SurvivalAlivePilotIcon
	{
		ControlName				ImagePanel
		xpos					-3
		ypos					-1
		zpos					1000
		wide					21
		tall					21
		visible					0
		image					../ui/menu/scoreboard/sb_icon_pilot_kills
		scaleImage				1
		drawColor				"255 255 255 255"

		pin_to_sibling				SurvivalAlivePilotBG
		pin_corner_to_sibling		1
		pin_to_sibling_corner		1
	}

	SurvivalAliveTeamBG
	{
		ControlName				ImagePanel
		xpos					4
		zpos					999
		wide					110
		tall					23
		visible					0
		image					HUD/white
		scaleImage				1
		drawColor				"0 0 0 140"

		pin_to_sibling				SurvivalAlivePilotBG
		pin_corner_to_sibling		1
		pin_to_sibling_corner		0
	}

	SurvivalAliveTeamLabel
	{
		ControlName				Label
		zpos					1000
		wide					110
		tall					23
		visible					0
		font					HudFontMed
		labelText				""
		textAlignment			center
		allCaps					1
		fgcolor_override		"255 255 255 255"

		pin_to_sibling				SurvivalAliveTeamBG
		pin_corner_to_sibling		8
		pin_to_sibling_corner		8
	}

	SurvivalKillsBG
	{
		ControlName				ImagePanel
		xpos					4
		zpos					999
		wide					52
		tall					23
		visible					0
		image					HUD/white
		scaleImage				1
		drawColor				"0 0 0 140"

		pin_to_sibling				SurvivalAliveTeamBG
		pin_corner_to_sibling		1
		pin_to_sibling_corner		0
	}

	SurvivalKillsIcon
	{
		ControlName				ImagePanel
		xpos					-3
		ypos					-1
		zpos					1000
		wide					21
		tall					21
		visible					0
		image					../ui/menu/scoreboard/sb_icon_deaths
		scaleImage				1
		drawColor				"255 255 255 255"

		pin_to_sibling				SurvivalKillsBG
		pin_corner_to_sibling		0
		pin_to_sibling_corner		0
	}

	SurvivalKillsLabel
	{
		ControlName				Label
		xpos					3
		zpos					1000
		wide					24
		tall					21
		visible					0
		font					HudFontMed
		labelText				""
		textAlignment			west
		fgcolor_override		"255 255 255 255"

		pin_to_sibling				SurvivalKillsIcon
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	// Survival: time until the local player respawns, where the kill replay countdown (timeToKillTimerText) is
	SurvivalRespawnTimer
	{
		ControlName				Label
		xpos					0
		ypos					-78
		zpos					200
		wide					512
		tall					32
		visible					0
		font					HudFontLarge
		labelText				""
		textAlignment			center
		fgcolor_override		"255 255 255 255"

		pin_to_sibling				SafeArea
		pin_corner_to_sibling		6
		pin_to_sibling_corner		6
	}

	// Survival: under the announcement that the local player is a Spectre (its subtext ends about 54 above the centre),
	// what his two abilities do, each after the key it is on. Their own labels: the announcement's second subtext wraps,
	// which the key icons do not work with.
	SurvivalSpectreHelp_0
	{
		ControlName				Label
		xpos					0
		ypos					-46
		zpos					3500
		wide					600
		tall					16
		visible					0
		font					HudFontMedSmall
		labelText				""
		textAlignment			center
		fgcolor_override		"255 255 255 255"

		pin_to_sibling				SafeArea
		pin_corner_to_sibling		8
		pin_to_sibling_corner		8
	}
	SurvivalSpectreHelp_1
	{
		ControlName				Label
		xpos					0
		ypos					-28
		zpos					3500
		wide					600
		tall					16
		visible					0
		font					HudFontMedSmall
		labelText				""
		textAlignment			center
		fgcolor_override		"255 255 255 255"

		pin_to_sibling				SafeArea
		pin_corner_to_sibling		8
		pin_to_sibling_corner		8
	}

	// Survival (cl_gamemode_survival_item.nut ShowLifeSplash): "+1 Life", centred just above the XP splashes (whose first
	// line is about 107 below the centre), in their font with its glow behind
	SurvivalLifeSplash
	{
		ControlName				Label
		xpos					c-200
		ypos					c82
		zpos					101
		wide					400
		tall					20
		visible					0
		font					HudFontMedSmall
		labelText				""
		textAlignment			center
		fgcolor_override		"255 255 255 255"
	}
	SurvivalLifeSplashGlow
	{
		ControlName				Label
		xpos					c-200
		ypos					c82
		zpos					100
		wide					400
		tall					20
		visible					0
		font					HudFontMedSmallGlow
		labelText				""
		textAlignment			center
		fgcolor_override		"255 255 255 255"
	}

	// Survival (cl_gamemode_survival_item.nut): world icon and distance of a spawn point's loot, one pair per item that can be marked at once
	SurvivalItemIcon_0
	{
		ControlName			ImagePanel
		wide				36
		tall				36
		visible				0
		image				HUD/progress_ring
		scaleImage			1
		drawColor			"255 255 255 255"
		zpos				1
	}
	SurvivalItemDistance_0
	{
		ControlName			Label
		wide				256
		tall				12
		visible				0
		font				HudFontSmall
		labelText			""
		textAlignment		center
		fgcolor_override	"255 255 255 255"
		zpos				240
	}
	SurvivalItemIcon_1
	{
		ControlName			ImagePanel
		wide				36
		tall				36
		visible				0
		image				HUD/progress_ring
		scaleImage			1
		drawColor			"255 255 255 255"
		zpos				1
	}
	SurvivalItemDistance_1
	{
		ControlName			Label
		wide				256
		tall				12
		visible				0
		font				HudFontSmall
		labelText			""
		textAlignment		center
		fgcolor_override	"255 255 255 255"
		zpos				240
	}
	SurvivalItemIcon_2
	{
		ControlName			ImagePanel
		wide				36
		tall				36
		visible				0
		image				HUD/progress_ring
		scaleImage			1
		drawColor			"255 255 255 255"
		zpos				1
	}
	SurvivalItemDistance_2
	{
		ControlName			Label
		wide				256
		tall				12
		visible				0
		font				HudFontSmall
		labelText			""
		textAlignment		center
		fgcolor_override	"255 255 255 255"
		zpos				240
	}
	SurvivalItemIcon_3
	{
		ControlName			ImagePanel
		wide				36
		tall				36
		visible				0
		image				HUD/progress_ring
		scaleImage			1
		drawColor			"255 255 255 255"
		zpos				1
	}
	SurvivalItemDistance_3
	{
		ControlName			Label
		wide				256
		tall				12
		visible				0
		font				HudFontSmall
		labelText			""
		textAlignment		center
		fgcolor_override	"255 255 255 255"
		zpos				240
	}
	SurvivalItemIcon_4
	{
		ControlName			ImagePanel
		wide				36
		tall				36
		visible				0
		image				HUD/progress_ring
		scaleImage			1
		drawColor			"255 255 255 255"
		zpos				1
	}
	SurvivalItemDistance_4
	{
		ControlName			Label
		wide				256
		tall				12
		visible				0
		font				HudFontSmall
		labelText			""
		textAlignment		center
		fgcolor_override	"255 255 255 255"
		zpos				240
	}
	SurvivalItemIcon_5
	{
		ControlName			ImagePanel
		wide				36
		tall				36
		visible				0
		image				HUD/progress_ring
		scaleImage			1
		drawColor			"255 255 255 255"
		zpos				1
	}
	SurvivalItemDistance_5
	{
		ControlName			Label
		wide				256
		tall				12
		visible				0
		font				HudFontSmall
		labelText			""
		textAlignment		center
		fgcolor_override	"255 255 255 255"
		zpos				240
	}
	SurvivalItemIcon_6
	{
		ControlName			ImagePanel
		wide				36
		tall				36
		visible				0
		image				HUD/progress_ring
		scaleImage			1
		drawColor			"255 255 255 255"
		zpos				1
	}
	SurvivalItemDistance_6
	{
		ControlName			Label
		wide				256
		tall				12
		visible				0
		font				HudFontSmall
		labelText			""
		textAlignment		center
		fgcolor_override	"255 255 255 255"
		zpos				240
	}
	SurvivalItemIcon_7
	{
		ControlName			ImagePanel
		wide				36
		tall				36
		visible				0
		image				HUD/progress_ring
		scaleImage			1
		drawColor			"255 255 255 255"
		zpos				1
	}
	SurvivalItemDistance_7
	{
		ControlName			Label
		wide				256
		tall				12
		visible				0
		font				HudFontSmall
		labelText			""
		textAlignment		center
		fgcolor_override	"255 255 255 255"
		zpos				240
	}
	SurvivalItemIcon_8
	{
		ControlName			ImagePanel
		wide				36
		tall				36
		visible				0
		image				HUD/progress_ring
		scaleImage			1
		drawColor			"255 255 255 255"
		zpos				1
	}
	SurvivalItemDistance_8
	{
		ControlName			Label
		wide				256
		tall				12
		visible				0
		font				HudFontSmall
		labelText			""
		textAlignment		center
		fgcolor_override	"255 255 255 255"
		zpos				240
	}
	SurvivalItemIcon_9
	{
		ControlName			ImagePanel
		wide				36
		tall				36
		visible				0
		image				HUD/progress_ring
		scaleImage			1
		drawColor			"255 255 255 255"
		zpos				1
	}
	SurvivalItemDistance_9
	{
		ControlName			Label
		wide				256
		tall				12
		visible				0
		font				HudFontSmall
		labelText			""
		textAlignment		center
		fgcolor_override	"255 255 255 255"
		zpos				240
	}
	SurvivalItemIcon_10
	{
		ControlName			ImagePanel
		wide				36
		tall				36
		visible				0
		image				HUD/progress_ring
		scaleImage			1
		drawColor			"255 255 255 255"
		zpos				1
	}
	SurvivalItemDistance_10
	{
		ControlName			Label
		wide				256
		tall				12
		visible				0
		font				HudFontSmall
		labelText			""
		textAlignment		center
		fgcolor_override	"255 255 255 255"
		zpos				240
	}
	SurvivalItemIcon_11
	{
		ControlName			ImagePanel
		wide				36
		tall				36
		visible				0
		image				HUD/progress_ring
		scaleImage			1
		drawColor			"255 255 255 255"
		zpos				1
	}
	SurvivalItemDistance_11
	{
		ControlName			Label
		wide				256
		tall				12
		visible				0
		font				HudFontSmall
		labelText			""
		textAlignment		center
		fgcolor_override	"255 255 255 255"
		zpos				240
	}

	// Survival (cl_gamemode_survival_item.nut): the picture over a sight or a mod lying nearby, which is small on the ground
	SurvivalLootIcon_0
	{
		ControlName			ImagePanel
		wide				24
		tall				24
		visible				0
		image				HUD/progress_ring
		scaleImage			1
		drawColor			"255 255 255 255"
		zpos				1
	}
	SurvivalLootIcon_1
	{
		ControlName			ImagePanel
		wide				24
		tall				24
		visible				0
		image				HUD/progress_ring
		scaleImage			1
		drawColor			"255 255 255 255"
		zpos				1
	}
	SurvivalLootIcon_2
	{
		ControlName			ImagePanel
		wide				24
		tall				24
		visible				0
		image				HUD/progress_ring
		scaleImage			1
		drawColor			"255 255 255 255"
		zpos				1
	}
	SurvivalLootIcon_3
	{
		ControlName			ImagePanel
		wide				24
		tall				24
		visible				0
		image				HUD/progress_ring
		scaleImage			1
		drawColor			"255 255 255 255"
		zpos				1
	}
	SurvivalLootIcon_4
	{
		ControlName			ImagePanel
		wide				24
		tall				24
		visible				0
		image				HUD/progress_ring
		scaleImage			1
		drawColor			"255 255 255 255"
		zpos				1
	}
	SurvivalLootIcon_5
	{
		ControlName			ImagePanel
		wide				24
		tall				24
		visible				0
		image				HUD/progress_ring
		scaleImage			1
		drawColor			"255 255 255 255"
		zpos				1
	}
	SurvivalLootIcon_6
	{
		ControlName			ImagePanel
		wide				24
		tall				24
		visible				0
		image				HUD/progress_ring
		scaleImage			1
		drawColor			"255 255 255 255"
		zpos				1
	}
	SurvivalLootIcon_7
	{
		ControlName			ImagePanel
		wide				24
		tall				24
		visible				0
		image				HUD/progress_ring
		scaleImage			1
		drawColor			"255 255 255 255"
		zpos				1
	}

	// Survival (cl_gamemode_survival_item.nut): what use does with the loot item the player looks at, under the crosshair,
	// and under it what the item has on it, goes on or replaces
	SurvivalLootPrompt
	{
		ControlName				Label
		xpos					0
		ypos					34
		zpos					240
		wide					512
		tall					18
		visible					0
		font					HudFontMedSmall
		labelText				""
		textAlignment			center
		fgcolor_override		"255 255 255 255"

		pin_to_sibling				SafeArea
		pin_corner_to_sibling		8
		pin_to_sibling_corner		8
	}
	SurvivalLootPromptLine_0
	{
		ControlName				Label
		xpos					0
		ypos					50
		zpos					240
		wide					512
		tall					12
		visible					0
		font					HudFontSmall
		labelText				""
		textAlignment			center
		fgcolor_override		"255 255 255 255"

		pin_to_sibling				SafeArea
		pin_corner_to_sibling		8
		pin_to_sibling_corner		8
	}
	SurvivalLootPromptLine_1
	{
		ControlName				Label
		xpos					0
		ypos					62
		zpos					240
		wide					512
		tall					12
		visible					0
		font					HudFontSmall
		labelText				""
		textAlignment			center
		fgcolor_override		"255 255 255 255"

		pin_to_sibling				SafeArea
		pin_corner_to_sibling		8
		pin_to_sibling_corner		8
	}

	// Fix script error
	CoopPlayerTurret12
	{
		ControlName					CNestedPanel
		wide						300
		tall						32
		visible						0
		controlSettingsFile			"scripts/screens/coop_turret_world_icon.res"
	}
	CoopPlayerTurret13
	{
		ControlName					CNestedPanel
		wide						300
		tall						32
		visible						0
		controlSettingsFile			"scripts/screens/coop_turret_world_icon.res"
	}
	CoopPlayerTurret14
	{
		ControlName					CNestedPanel
		wide						300
		tall						32
		visible						0
		controlSettingsFile			"scripts/screens/coop_turret_world_icon.res"
	}
	CoopPlayerTurret15
	{
		ControlName					CNestedPanel
		wide						300
		tall						32
		visible						0
		controlSettingsFile			"scripts/screens/coop_turret_world_icon.res"
	}
	CoopPlayerTurret16
	{
		ControlName					CNestedPanel
		wide						300
		tall						32
		visible						0
		controlSettingsFile			"scripts/screens/coop_turret_world_icon.res"
	}
	CoopPlayerTurret17
	{
		ControlName					CNestedPanel
		wide						300
		tall						32
		visible						0
		controlSettingsFile			"scripts/screens/coop_turret_world_icon.res"
	}
	CoopPlayerTurret18
	{
		ControlName					CNestedPanel
		wide						300
		tall						32
		visible						0
		controlSettingsFile			"scripts/screens/coop_turret_world_icon.res"
	}
	CoopPlayerTurret19
	{
		ControlName					CNestedPanel
		wide						300
		tall						32
		visible						0
		controlSettingsFile			"scripts/screens/coop_turret_world_icon.res"
	}
	CoopPlayerTurret20
	{
		ControlName					CNestedPanel
		wide						300
		tall						32
		visible						0
		controlSettingsFile			"scripts/screens/coop_turret_world_icon.res"
	}
	CoopPlayerTurret21
	{
		ControlName					CNestedPanel
		wide						300
		tall						32
		visible						0
		controlSettingsFile			"scripts/screens/coop_turret_world_icon.res"
	}
	CoopPlayerTurret22
	{
		ControlName					CNestedPanel
		wide						300
		tall						32
		visible						0
		controlSettingsFile			"scripts/screens/coop_turret_world_icon.res"
	}
	CoopPlayerTurret23
	{
		ControlName					CNestedPanel
		wide						300
		tall						32
		visible						0
		controlSettingsFile			"scripts/screens/coop_turret_world_icon.res"
	}
	CoopPlayerTurret24
	{
		ControlName					CNestedPanel
		wide						300
		tall						32
		visible						0
		controlSettingsFile			"scripts/screens/coop_turret_world_icon.res"
	}
	CoopPlayerTurret25
	{
		ControlName					CNestedPanel
		wide						300
		tall						32
		visible						0
		controlSettingsFile			"scripts/screens/coop_turret_world_icon.res"
	}
	CoopPlayerTurret26
	{
		ControlName					CNestedPanel
		wide						300
		tall						32
		visible						0
		controlSettingsFile			"scripts/screens/coop_turret_world_icon.res"
	}
	CoopPlayerTurret27
	{
		ControlName					CNestedPanel
		wide						300
		tall						32
		visible						0
		controlSettingsFile			"scripts/screens/coop_turret_world_icon.res"
	}
	CoopPlayerTurret28
	{
		ControlName					CNestedPanel
		wide						300
		tall						32
		visible						0
		controlSettingsFile			"scripts/screens/coop_turret_world_icon.res"
	}
	CoopPlayerTurret29
	{
		ControlName					CNestedPanel
		wide						300
		tall						32
		visible						0
		controlSettingsFile			"scripts/screens/coop_turret_world_icon.res"
	}
	CoopPlayerTurret30
	{
		ControlName					CNestedPanel
		wide						300
		tall						32
		visible						0
		controlSettingsFile			"scripts/screens/coop_turret_world_icon.res"
	}
	CoopPlayerTurret31
	{
		ControlName					CNestedPanel
		wide						300
		tall						32
		visible						0
		controlSettingsFile			"scripts/screens/coop_turret_world_icon.res"
	}
	CoopPlayerTurret32
	{
		ControlName					CNestedPanel
		wide						300
		tall						32
		visible						0
		controlSettingsFile			"scripts/screens/coop_turret_world_icon.res"
	}

	// Defuse (cl_big_brother.nut): the notice at the left while a bomb is planted. Top to bottom: "the bomb has been planted" on a
	// yellow flash, what the local player's team has to do, and the site with the countdown to the explosion next to a stopwatch
	BBPanelHackedNotificationBG
	{
		ControlName				ImagePanel
		xpos					21
		ypos					162
		zpos					999
		wide					512
		tall					32
		visible					0
		image					HUD/notification_bg_yellow
		scaleImage				1
		drawColor				"255 255 255 255"
	}

	BBPanelHackedNotification
	{
		ControlName				Label
		xpos					30
		ypos					162
		zpos					1000
		wide					400
		tall					18
		visible					0
		font					HudFontMedSmall
		labelText				""
		textAlignment			center
		auto_wide_tocontents	1
		allCaps					1
		fgcolor_override		"255 255 255 255"
	}

	BBPanelHackedSubNotification
	{
		ControlName				Label
		zpos					1000
		wide					400
		tall					15
		visible					0
		font					HudFontMedSmall
		labelText				""
		textAlignment			center
		auto_wide_tocontents	1
		allCaps					1
		fgcolor_override		"255 255 255 255"

		pin_to_sibling				BBPanelHackedNotification
		pin_corner_to_sibling		0
		pin_to_sibling_corner		2
	}

	BBPanelStopWatchBG
	{
		ControlName				ImagePanel
		xpos					10
		ypos					2
		zpos					999
		wide					256
		tall					32
		visible					0
		image					HUD/notification_bg_black
		scaleImage				1
		drawColor				"255 255 255 255"

		pin_to_sibling				BBPanelHackedSubNotification
		pin_corner_to_sibling		0
		pin_to_sibling_corner		2
	}

	BBPanelStopWatchIcon
	{
		ControlName				ImagePanel
		xpos					4
		ypos					2
		zpos					1000
		wide					32
		tall					32
		visible					0
		image					HUD/stopwatch_icon
		scaleImage				1
		drawColor				"255 255 255 255"

		pin_to_sibling				BBPanelHackedSubNotification
		pin_corner_to_sibling		0
		pin_to_sibling_corner		2
	}

	BBPanelLabel
	{
		ControlName				Label
		xpos					0
		ypos					-3
		zpos					1000
		wide					400
		tall					25
		visible					0
		font					HudFontMed
		labelText				""
		textAlignment			center
		auto_wide_tocontents	1
		allCaps					1
		fgcolor_override		"152 189 215 255"

		pin_to_sibling				BBPanelStopWatchIcon
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	BBPanelTimerNotification
	{
		ControlName				Label
		xpos					10
		zpos					1000
		wide					400
		tall					25
		visible					0
		font					HudFontMed
		labelText				""
		textAlignment			center
		auto_wide_tocontents	1
		allCaps					1
		fgcolor_override		"255 255 255 255"

		pin_to_sibling				BBPanelLabel
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	// Defuse: "your teammate is planting the bomb", above the middle of the screen
	MyTeamPlayerBBPanelHacking
	{
		ControlName				Label
		xpos					0
		ypos					-30
		zpos					1000
		wide					400
		tall					30
		visible					0
		font					HudFontLarge
		labelText				""
		textAlignment			center
		auto_wide_tocontents	1
		allCaps					1
		fgcolor_override		"255 255 255 255"

		pin_to_sibling				AnnouncementAnchor
		pin_corner_to_sibling		6
		pin_to_sibling_corner		4
	}
}
