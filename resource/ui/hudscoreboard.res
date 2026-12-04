"Resource/UI/HudScoreboard.res"
{
	Screen
	{
		ControlName		ImagePanel
		wide			%100
		tall			%100
		visible			1
		scaleImage		1
		fillColor		"0 0 0 0"
		drawColor		"0 0 0 0"
	}

	// Main header

	ScoreboardBackground
	{
		ControlName				ImagePanel
		pin_to_sibling			Screen
		pin_corner_to_sibling	8
		pin_to_sibling_corner	8
		zpos					1008
		wide					700
		tall					338
		image					"../ui/menu/scoreboard/scoreboard"
		visible					0
		scaleImage				1
	}

	ScoreboardHeaderBackground
	{
		ControlName				Label
		pin_to_sibling			ScoreboardBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1010
		wide					700
		tall					78
		visible					0
		labelText				""
		//bgcolor_override 		"255 127 127 127"
	}

	ScoreboardGametypeAndMap
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos 					-9
		ypos					-7
		zpos					1012
		auto_wide_tocontents	1
		auto_tall_tocontents	1
		visible					1
		font					ScoreboardTitleFont
		labelText				""
		allcaps					1
		fgcolor_override	 	"204 234 255 255"
		//bgcolor_override 		"255 0 0 127"
	}
	ScoreboardHeaderGametypeDesc
	{
		ControlName				Label
		pin_to_sibling			ScoreboardGametypeAndMap
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		ypos					-2
		zpos					1012
		auto_wide_tocontents	1
		auto_tall_tocontents	1
		visible					1
		font					ScoreboardFont
		labelText				"SOME OTHER TEXT"
		allcaps					1
		fgcolor_override	 	"204 234 255 255"
		//bgcolor_override 		"0 255 0 127"
	}
	ScoreboardLossProtection
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderGametypeDesc
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		ypos					9
		zpos					1012
		auto_wide_tocontents	1
		auto_tall_tocontents	1
		visible					1
		font					ScoreboardColumnHeaderFont
		labelText				"#LATE_JOIN_NO_LOSS"
		allcaps					1
		fgcolor_override	 	"211 171 8 255"
	}

	// Connection column label and icon
	ConnectionColumnLabel
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnHeader
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	3
		pin_to_sibling_corner	3
		xpos 					-5
		visible					1
		labelText				"#SCOREBOARD_CONNECTION"	[$GAMECONSOLE]
		labelText				"#SCOREBOARD_PING"			[!$GAMECONSOLE]
		fgcolor_override 		"155 178 194 255"
		//bgcolor_override 		"0 250 255 127"
	}
	ConnectionColumnIconBackground
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnIconBackground
		pin_to_sibling			ConnectionColumnLabel
		pin_corner_to_sibling	6
		pin_to_sibling_corner	4
		visible					1
	}
	ConnectionColumnIcon
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardColumnIcon
		pin_to_sibling			ConnectionColumnIconBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		visible					1
		image					"../ui/menu/scoreboard/sb_icon_ping"
		drawColor				"255 255 255 127"
	}
	//ConnectionColumnHeaderIcon
	//{
	//	ControlName				ImagePanel
	//	InheritProperties 		ScoreboardColumnConnection
	//	pin_to_sibling			ConnectionColumnLabel
	//	pin_corner_to_sibling	8
	//	pin_to_sibling_corner	8
	//	visible					1
	//	image					"../ui/menu/scoreboard/connection_quality_header"
	//	drawColor 				"155 178 194 255"
	//}

	// Data column labels
	ScoreboardColumnLabels6
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnHeader
		pin_to_sibling			ConnectionColumnLabel
		pin_corner_to_sibling	3
		pin_to_sibling_corner	2
		xpos 					1
		labelText				"[Column 6]"
		//bgcolor_override 		"255 255 0 127"
	}
	ScoreboardColumnLabels5
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnHeader
		pin_to_sibling			ScoreboardColumnLabels6
		pin_corner_to_sibling	3
		pin_to_sibling_corner	2
		xpos					1
		labelText				"[Column 5]"
		//bgcolor_override 		"255 255 0 127"
	}
	ScoreboardColumnLabels4
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnHeader
		pin_to_sibling			ScoreboardColumnLabels5
		pin_corner_to_sibling	3
		pin_to_sibling_corner	2
		xpos					1
		labelText				"[Column 4]"
		//bgcolor_override 		"255 255 0 127"
	}
	ScoreboardColumnLabels3
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnHeader
		pin_to_sibling			ScoreboardColumnLabels4
		pin_corner_to_sibling	3
		pin_to_sibling_corner	2
		xpos					1
		labelText				"[Column 3]"
		//bgcolor_override 		"255 0 255 127"
	}
	ScoreboardColumnLabels2
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnHeader
		pin_to_sibling			ScoreboardColumnLabels3
		pin_corner_to_sibling	3
		pin_to_sibling_corner	2
		xpos					1
		labelText				"[Column 2]"
		//bgcolor_override	 	"130 255 0 127"
	}
	ScoreboardColumnLabels1
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnHeader
		pin_to_sibling			ScoreboardColumnLabels2
		pin_corner_to_sibling	3
		pin_to_sibling_corner	2
		xpos					1
		labelText				"[Column 1]"
		//bgcolor_override 		"0 255 120 127"
	}
	ScoreboardColumnLabels0
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnHeader
		pin_to_sibling			ScoreboardColumnLabels1
		pin_corner_to_sibling	3
		pin_to_sibling_corner	2
		xpos					1
		labelText				"[Column 0]"
		//bgcolor_override 		"0 123 0 127"
	}


	// Column icon backgrounds
	ScoreboardColumnIconBackground6
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnIconBackground
		pin_to_sibling			ScoreboardColumnLabels6
		pin_corner_to_sibling	6
		pin_to_sibling_corner	4
	}
	ScoreboardColumnIconBackground5
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnIconBackground
		pin_to_sibling			ScoreboardColumnLabels5
		pin_corner_to_sibling	6
		pin_to_sibling_corner	4
	}
	ScoreboardColumnIconBackground4
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnIconBackground
		pin_to_sibling			ScoreboardColumnLabels4
		pin_corner_to_sibling	6
		pin_to_sibling_corner	4
	}
	ScoreboardColumnIconBackground3
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnIconBackground
		pin_to_sibling			ScoreboardColumnLabels3
		pin_corner_to_sibling	6
		pin_to_sibling_corner	4
	}
	ScoreboardColumnIconBackground2
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnIconBackground
		pin_to_sibling			ScoreboardColumnLabels2
		pin_corner_to_sibling	6
		pin_to_sibling_corner	4
	}
	ScoreboardColumnIconBackground1
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnIconBackground
		pin_to_sibling			ScoreboardColumnLabels1
		pin_corner_to_sibling	6
		pin_to_sibling_corner	4
	}


	// Column icons
	ScoreboardColumnIcon6
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardColumnIcon
		pin_to_sibling			ScoreboardColumnLabels6
		pin_corner_to_sibling	6
		pin_to_sibling_corner	4
	}

	ScoreboardColumnIcon5
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardColumnIcon
		pin_to_sibling			ScoreboardColumnLabels5
		pin_corner_to_sibling	6
		pin_to_sibling_corner	4
	}

	ScoreboardColumnIcon4
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardColumnIcon
		pin_to_sibling			ScoreboardColumnLabels4
		pin_corner_to_sibling	6
		pin_to_sibling_corner	4
	}

	ScoreboardColumnIcon3
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardColumnIcon
		pin_to_sibling			ScoreboardColumnLabels3
		pin_corner_to_sibling	6
		pin_to_sibling_corner	4
	}

	ScoreboardColumnIcon2
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardColumnIcon
		pin_to_sibling			ScoreboardColumnLabels2
		pin_corner_to_sibling	6
		pin_to_sibling_corner	4
	}

	ScoreboardColumnIcon1
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardColumnIcon
		pin_to_sibling			ScoreboardColumnLabels1
		pin_corner_to_sibling	6
		pin_to_sibling_corner	4
	}




	// My team info
	ScoreboardMyTeamScore
	{
		ControlName				Label
		InheritProperties		ScoreboardTeamScore
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardMyTeamLogo
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardTeamLogo
		pin_to_sibling			ScoreboardMyTeamScore
		pin_corner_to_sibling	4
		pin_to_sibling_corner	6
	}

	// Enemy team info
	ScoreboardEnemyTeamScore
	{
		ControlName				Label
		InheritProperties		ScoreboardTeamScore
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardEnemyTeamLogo
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardTeamLogo
		pin_to_sibling			ScoreboardEnemyTeamScore
		pin_corner_to_sibling	4
		pin_to_sibling_corner	6
	}


	// Multi team modes: the heading of each group of player rows, a bar with the team's name and its totals of the score
	// columns (ScoreboardGroupTotal<group>_<column>, under the column of the same number). Beside the group its score, logo
	// and name, and a line between the names and the score columns of its rows. LayoutScoreboardGroups in cl_scoreboard.nut
	// places and sizes them all, in pixels from the top left of the header.
	ScoreboardGroupHeading0
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1011
		wide					594
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			west
		textinsetx				8
		allcaps					1
		labelText				""
		fgcolor_override		"230 230 230 255"
		bgcolor_override		"156 71 6 255"
		paintbackground			1
	}
	ScoreboardGroupHeading1
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1011
		wide					594
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			west
		textinsetx				8
		allcaps					1
		labelText				""
		fgcolor_override		"230 230 230 255"
		bgcolor_override		"156 71 6 255"
		paintbackground			1
	}
	ScoreboardGroupHeading2
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1011
		wide					594
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			west
		textinsetx				8
		allcaps					1
		labelText				""
		fgcolor_override		"230 230 230 255"
		bgcolor_override		"156 71 6 255"
		paintbackground			1
	}
	ScoreboardGroupHeading3
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1011
		wide					594
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			west
		textinsetx				8
		allcaps					1
		labelText				""
		fgcolor_override		"230 230 230 255"
		bgcolor_override		"156 71 6 255"
		paintbackground			1
	}
	ScoreboardGroupHeading4
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1011
		wide					594
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			west
		textinsetx				8
		allcaps					1
		labelText				""
		fgcolor_override		"230 230 230 255"
		bgcolor_override		"156 71 6 255"
		paintbackground			1
	}
	ScoreboardGroupHeading5
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1011
		wide					594
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			west
		textinsetx				8
		allcaps					1
		labelText				""
		fgcolor_override		"230 230 230 255"
		bgcolor_override		"156 71 6 255"
		paintbackground			1
	}
	ScoreboardGroupHeading6
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1011
		wide					594
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			west
		textinsetx				8
		allcaps					1
		labelText				""
		fgcolor_override		"230 230 230 255"
		bgcolor_override		"156 71 6 255"
		paintbackground			1
	}
	ScoreboardGroupHeading7
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1011
		wide					594
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			west
		textinsetx				8
		allcaps					1
		labelText				""
		fgcolor_override		"230 230 230 255"
		bgcolor_override		"156 71 6 255"
		paintbackground			1
	}
	ScoreboardGroupScore0
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					101
		tall					20
		visible					0
		font					ScoreboardFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupLogo0
	{
		ControlName				ImagePanel
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					40
		tall					40
		visible					0
		scaleImage				1
	}
	ScoreboardGroupName0
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					101
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		allcaps					1
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupLine0
	{
		ControlName				Label
		InheritProperties		ScoreboardColumnLine
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardGroupTotal0_0
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal0_1
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal0_2
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal0_3
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal0_4
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal0_5
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal0_6
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupScore1
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					101
		tall					20
		visible					0
		font					ScoreboardFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupLogo1
	{
		ControlName				ImagePanel
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					40
		tall					40
		visible					0
		scaleImage				1
	}
	ScoreboardGroupName1
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					101
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		allcaps					1
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupLine1
	{
		ControlName				Label
		InheritProperties		ScoreboardColumnLine
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardGroupTotal1_0
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal1_1
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal1_2
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal1_3
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal1_4
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal1_5
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal1_6
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupScore2
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					101
		tall					20
		visible					0
		font					ScoreboardFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupLogo2
	{
		ControlName				ImagePanel
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					40
		tall					40
		visible					0
		scaleImage				1
	}
	ScoreboardGroupName2
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					101
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		allcaps					1
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupLine2
	{
		ControlName				Label
		InheritProperties		ScoreboardColumnLine
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardGroupTotal2_0
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal2_1
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal2_2
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal2_3
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal2_4
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal2_5
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal2_6
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupScore3
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					101
		tall					20
		visible					0
		font					ScoreboardFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupLogo3
	{
		ControlName				ImagePanel
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					40
		tall					40
		visible					0
		scaleImage				1
	}
	ScoreboardGroupName3
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					101
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		allcaps					1
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupLine3
	{
		ControlName				Label
		InheritProperties		ScoreboardColumnLine
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardGroupTotal3_0
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal3_1
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal3_2
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal3_3
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal3_4
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal3_5
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal3_6
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupScore4
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					101
		tall					20
		visible					0
		font					ScoreboardFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupLogo4
	{
		ControlName				ImagePanel
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					40
		tall					40
		visible					0
		scaleImage				1
	}
	ScoreboardGroupName4
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					101
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		allcaps					1
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupLine4
	{
		ControlName				Label
		InheritProperties		ScoreboardColumnLine
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardGroupTotal4_0
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal4_1
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal4_2
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal4_3
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal4_4
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal4_5
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal4_6
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupScore5
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					101
		tall					20
		visible					0
		font					ScoreboardFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupLogo5
	{
		ControlName				ImagePanel
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					40
		tall					40
		visible					0
		scaleImage				1
	}
	ScoreboardGroupName5
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					101
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		allcaps					1
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupLine5
	{
		ControlName				Label
		InheritProperties		ScoreboardColumnLine
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardGroupTotal5_0
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal5_1
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal5_2
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal5_3
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal5_4
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal5_5
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal5_6
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupScore6
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					101
		tall					20
		visible					0
		font					ScoreboardFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupLogo6
	{
		ControlName				ImagePanel
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					40
		tall					40
		visible					0
		scaleImage				1
	}
	ScoreboardGroupName6
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					101
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		allcaps					1
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupLine6
	{
		ControlName				Label
		InheritProperties		ScoreboardColumnLine
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardGroupTotal6_0
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal6_1
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal6_2
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal6_3
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal6_4
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal6_5
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal6_6
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupScore7
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					101
		tall					20
		visible					0
		font					ScoreboardFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupLogo7
	{
		ControlName				ImagePanel
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					40
		tall					40
		visible					0
		scaleImage				1
	}
	ScoreboardGroupName7
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					101
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		allcaps					1
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupLine7
	{
		ControlName				Label
		InheritProperties		ScoreboardColumnLine
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardGroupTotal7_0
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal7_1
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal7_2
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal7_3
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal7_4
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal7_5
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
	ScoreboardGroupTotal7_6
	{
		ControlName				Label
		pin_to_sibling			ScoreboardHeaderBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		zpos					1012
		wide					30
		tall					10
		visible					0
		font					ScoreboardColumnHeaderFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}

	// Left side column lines
	ScoreboardMyTeamColumnLineMic
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnLine
		pin_to_sibling			ScoreboardTeammateMic0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		visible 				1
	}
	ScoreboardMyTeamColumnLinePlayerNumber
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnLine
		pin_to_sibling			ScoreboardTeammatePlayerNumber0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		visible 				1
	}
	ScoreboardMyTeamColumnLineStatus
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnLine
		pin_to_sibling			ScoreboardTeammateStatus0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		visible 				1
	}
	ScoreboardMyTeamColumnLineLvl
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnLine
		pin_to_sibling			ScoreboardTeammateLvl0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		visible 				1
	}

	ScoreboardEnemyTeamColumnLineMic
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnLine
		pin_to_sibling			ScoreboardOpponentMic0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		visible 				1
	}
	ScoreboardEnemyTeamColumnLinePlayerNumber
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnLine
		pin_to_sibling			ScoreboardOpponentPlayerNumber0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		visible 				1
	}
	ScoreboardEnemyTeamColumnLineStatus
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnLine
		pin_to_sibling			ScoreboardOpponentStatus0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		visible 				1
	}
	ScoreboardEnemyTeamColumnLineLvl
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnLine
		pin_to_sibling			ScoreboardOpponentLvl0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		visible 				1
	}


	// Right data column lines
	ScoreboardMyTeamColumnLineConnection
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnLine
		pin_to_sibling			ScoreboardTeammateConnection0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		//visible 				1
		//bgcolor_override 		"255 0 0 255"
	}
	ScoreboardMyTeamDataColumnLine6
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnLine
		pin_to_sibling			ScoreboardTeammateColumn6_0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		//bgcolor_override 		"0 255 0 255"
	}
	ScoreboardMyTeamDataColumnLine5
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnLine
		pin_to_sibling			ScoreboardTeammateColumn5_0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		//bgcolor_override 		"0 0 255 255"
	}
	ScoreboardMyTeamDataColumnLine4
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnLine
		pin_to_sibling			ScoreboardTeammateColumn4_0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		//bgcolor_override 		"0 0 255 255"
	}
	ScoreboardMyTeamDataColumnLine3
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnLine
		pin_to_sibling			ScoreboardTeammateColumn3_0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		//bgcolor_override 		"0 0 255 255"
	}
	ScoreboardMyTeamDataColumnLine2
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnLine
		pin_to_sibling			ScoreboardTeammateColumn2_0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		//bgcolor_override 		"0 0 255 255"
	}
	ScoreboardMyTeamDataColumnLine1
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnLine
		pin_to_sibling			ScoreboardTeammateColumn1_0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		//bgcolor_override 		"0 0 255 255"
	}
	ScoreboardMyTeamDataColumnLine0
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnLine
		pin_to_sibling			ScoreboardTeammateColumn0_0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		//bgcolor_override 		"0 0 255 255"
	}



	ScoreboardEnemyTeamColumnLineConnection
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnLine
		pin_to_sibling			ScoreboardOpponentConnection0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		//visible 				1
		//bgcolor_override 		"255 0 0 255"
	}
	ScoreboardEnemyTeamDataColumnLine6
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnLine
		pin_to_sibling			ScoreboardOpponentColumn6_0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		//bgcolor_override 		"0 255 0 255"
	}
	ScoreboardEnemyTeamDataColumnLine5
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnLine
		pin_to_sibling			ScoreboardOpponentColumn5_0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		//bgcolor_override 		"0 0 255 255"
	}
	ScoreboardEnemyTeamDataColumnLine4
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnLine
		pin_to_sibling			ScoreboardOpponentColumn4_0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		//bgcolor_override 		"0 0 255 255"
	}
	ScoreboardEnemyTeamDataColumnLine3
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnLine
		pin_to_sibling			ScoreboardOpponentColumn3_0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		//bgcolor_override 		"0 0 255 255"
	}
	ScoreboardEnemyTeamDataColumnLine2
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnLine
		pin_to_sibling			ScoreboardOpponentColumn2_0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		//bgcolor_override 		"0 0 255 255"
	}
	ScoreboardEnemyTeamDataColumnLine1
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnLine
		pin_to_sibling			ScoreboardOpponentColumn1_0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		//bgcolor_override 		"0 0 255 255"
	}
	ScoreboardEnemyTeamDataColumnLine0
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnLine
		pin_to_sibling			ScoreboardOpponentColumn0_0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		//bgcolor_override 		"0 0 255 255"
	}


	// Friendly players
	ScoreboardTeammateBackground0
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardMyTeamScore
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		ypos					0
	}
	ScoreboardTeammateSelection0
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardTeammatePlayerNumber0
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateMic0
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardTeammatePlayerNumber0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateStatus0
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		pin_to_sibling			ScoreboardTeammateMic0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateArt0
	{
		ControlName				CNestedPanel
		InheritProperties 		ScoreboardPlayerArt
		pin_to_sibling			ScoreboardTeammateStatus0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateLvl0
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardTeammateArt0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateName0
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardTeammateLvl0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammatePartyLeader0
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardTeammateName0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateConnection0
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardTeammateBackground0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
	}
	ScoreboardTeammatePing0
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateColumn6_0
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateConnection0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		xpos					1
	}
	ScoreboardTeammateColumn5_0
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn6_0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn4_0
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn5_0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn3_0
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn4_0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn2_0
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn3_0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn1_0
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn2_0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn0_0
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn1_0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}

	ScoreboardTeammateBackground1
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
	}
	ScoreboardTeammateSelection1
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardTeammateBackground1
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardTeammatePlayerNumber1
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardTeammateBackground1
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateMic1
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardTeammatePlayerNumber1
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateStatus1
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		pin_to_sibling			ScoreboardTeammateMic1
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateArt1
	{
		ControlName				CNestedPanel
		InheritProperties 		ScoreboardPlayerArt
		pin_to_sibling			ScoreboardTeammateStatus1
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateLvl1
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardTeammateArt1
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateName1
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardTeammateLvl1
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammatePartyLeader1
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardTeammateName1
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateConnection1
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardTeammateBackground1
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
	}
	ScoreboardTeammatePing1
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardTeammateBackground1
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateColumn6_1
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateConnection1
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		xpos					1
	}
	ScoreboardTeammateColumn5_1
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn6_1
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn4_1
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn5_1
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn3_1
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn4_1
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn2_1
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn3_1
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn1_1
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn2_1
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn0_1
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn1_1
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}

	ScoreboardTeammateBackground2
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardTeammateBackground1
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
	}
	ScoreboardTeammateSelection2
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardTeammateBackground2
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardTeammatePlayerNumber2
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardTeammateBackground2
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateMic2
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardTeammatePlayerNumber2
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateStatus2
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		pin_to_sibling			ScoreboardTeammateMic2
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateArt2
	{
		ControlName				CNestedPanel
		InheritProperties 		ScoreboardPlayerArt
		pin_to_sibling			ScoreboardTeammateStatus2
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateLvl2
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardTeammateArt2
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateName2
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardTeammateLvl2
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammatePartyLeader2
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardTeammateName2
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateConnection2
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardTeammateBackground2
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
	}
	ScoreboardTeammatePing2
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardTeammateBackground2
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateColumn6_2
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateConnection2
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		xpos					1
	}
	ScoreboardTeammateColumn5_2
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn6_2
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn4_2
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn5_2
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn3_2
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn4_2
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn2_2
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn3_2
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn1_2
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn2_2
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn0_2
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn1_2
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}

	ScoreboardTeammateBackground3
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardTeammateBackground2
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
	}
	ScoreboardTeammateSelection3
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardTeammateBackground3
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardTeammatePlayerNumber3
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardTeammateBackground3
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateMic3
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardTeammatePlayerNumber3
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateStatus3
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		pin_to_sibling			ScoreboardTeammateMic3
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateArt3
	{
		ControlName				CNestedPanel
		InheritProperties 		ScoreboardPlayerArt
		pin_to_sibling			ScoreboardTeammateStatus3
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateLvl3
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardTeammateArt3
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateName3
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardTeammateLvl3
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammatePartyLeader3
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardTeammateName3
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateConnection3
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardTeammateBackground3
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
	}
	ScoreboardTeammatePing3
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardTeammateBackground3
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateColumn6_3
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateConnection3
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		xpos					1
	}
	ScoreboardTeammateColumn5_3
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn6_3
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn4_3
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn5_3
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn3_3
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn4_3
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn2_3
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn3_3
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn1_3
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn2_3
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn0_3
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn1_3
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}

	ScoreboardTeammateBackground4
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardTeammateBackground3
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
	}
	ScoreboardTeammateSelection4
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardTeammateBackground4
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardTeammatePlayerNumber4
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardTeammateBackground4
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateMic4
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardTeammatePlayerNumber4
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateStatus4
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		pin_to_sibling			ScoreboardTeammateMic4
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateArt4
	{
		ControlName				CNestedPanel
		InheritProperties 		ScoreboardPlayerArt
		pin_to_sibling			ScoreboardTeammateStatus4
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateLvl4
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardTeammateArt4
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateName4
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardTeammateLvl4
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammatePartyLeader4
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardTeammateName4
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateConnection4
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardTeammateBackground4
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
	}
	ScoreboardTeammatePing4
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardTeammateBackground4
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateColumn6_4
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateConnection4
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		xpos					1
	}
	ScoreboardTeammateColumn5_4
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn6_4
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn4_4
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn5_4
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn3_4
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn4_4
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn2_4
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn3_4
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn1_4
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn2_4
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn0_4
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn1_4
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}

	ScoreboardTeammateBackground5
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardTeammateBackground4
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
	}
	ScoreboardTeammateSelection5
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardTeammateBackground5
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardTeammatePlayerNumber5
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardTeammateBackground5
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateMic5
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardTeammatePlayerNumber5
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateStatus5
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		pin_to_sibling			ScoreboardTeammateMic5
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateArt5
	{
		ControlName				CNestedPanel
		InheritProperties 		ScoreboardPlayerArt
		pin_to_sibling			ScoreboardTeammateStatus5
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateLvl5
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardTeammateArt5
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateName5
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardTeammateLvl5
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammatePartyLeader5
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardTeammateName5
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateConnection5
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardTeammateBackground5
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
	}
	ScoreboardTeammatePing5
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardTeammateBackground5
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateColumn6_5
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateConnection5
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		xpos					1
	}
	ScoreboardTeammateColumn5_5
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn6_5
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn4_5
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn5_5
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn3_5
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn4_5
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn2_5
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn3_5
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn1_5
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn2_5
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn0_5
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn1_5
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}

	ScoreboardTeammateBackground6
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardTeammateBackground5
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
	}
	ScoreboardTeammateSelection6
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardTeammateBackground6
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardTeammatePlayerNumber6
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardTeammateBackground6
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateMic6
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardTeammatePlayerNumber6
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateStatus6
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		pin_to_sibling			ScoreboardTeammateMic6
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateArt6
	{
		ControlName				CNestedPanel
		InheritProperties 		ScoreboardPlayerArt
		pin_to_sibling			ScoreboardTeammateStatus6
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateLvl6
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardTeammateArt6
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateName6
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardTeammateLvl6
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammatePartyLeader6
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardTeammateName6
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateConnection6
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardTeammateBackground6
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
	}
	ScoreboardTeammatePing6
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardTeammateBackground6
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateColumn6_6
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateConnection6
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		xpos					1
	}
	ScoreboardTeammateColumn5_6
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn6_6
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn4_6
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn5_6
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn3_6
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn4_6
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn2_6
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn3_6
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn1_6
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn2_6
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn0_6
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn1_6
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}

	ScoreboardTeammateBackground7
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardTeammateBackground6
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
	}
	ScoreboardTeammateSelection7
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardTeammateBackground7
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardTeammatePlayerNumber7
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardTeammateBackground7
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateMic7
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardTeammatePlayerNumber7
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateStatus7
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		pin_to_sibling			ScoreboardTeammateMic7
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateArt7
	{
		ControlName				CNestedPanel
		InheritProperties 		ScoreboardPlayerArt
		pin_to_sibling			ScoreboardTeammateStatus7
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateLvl7
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardTeammateArt7
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateName7
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardTeammateLvl7
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammatePartyLeader7
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardTeammateName7
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateConnection7
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardTeammateBackground7
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
	}
	ScoreboardTeammatePing7
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardTeammateBackground7
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateColumn6_7
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateConnection7
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		xpos					1
	}
	ScoreboardTeammateColumn5_7
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn6_7
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn4_7
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn5_7
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn3_7
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn4_7
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn2_7
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn3_7
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn1_7
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn2_7
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn0_7
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn1_7
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}

	ScoreboardTeammateBackground8
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardTeammateBackground7
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
	}
	ScoreboardTeammateSelection8
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardTeammateBackground8
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardTeammatePlayerNumber8
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardTeammateBackground8
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateMic8
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardTeammatePlayerNumber8
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateStatus8
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		pin_to_sibling			ScoreboardTeammateMic8
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateArt8
	{
		ControlName				CNestedPanel
		InheritProperties 		ScoreboardPlayerArt
		pin_to_sibling			ScoreboardTeammateStatus8
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateLvl8
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardTeammateArt8
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateName8
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardTeammateLvl8
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammatePartyLeader8
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardTeammateName8
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateConnection8
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardTeammateBackground8
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
	}
	ScoreboardTeammatePing8
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardTeammateBackground8
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardTeammateColumn6_8
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateConnection8
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		xpos					1
	}
	ScoreboardTeammateColumn5_8
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn6_8
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn4_8
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn5_8
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn3_8
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn4_8
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn2_8
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn3_8
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn1_8
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn2_8
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardTeammateColumn0_8
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardTeammateColumn1_8
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}

	// Enemy players

	ScoreboardOpponentBackground0
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardEnemyTeamScore
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		ypos					0
	}
	ScoreboardOpponentSelection0
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardOpponentBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentPlayerNumber0
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardOpponentBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentMic0
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardOpponentPlayerNumber0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentStatus0
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		pin_to_sibling			ScoreboardOpponentMic0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentArt0
	{
		ControlName				CNestedPanel
		InheritProperties 		ScoreboardPlayerArt
		pin_to_sibling			ScoreboardOpponentStatus0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentLvl0
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardOpponentArt0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentName0
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardOpponentLvl0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentPartyLeader0
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardOpponentName0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentConnection0
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardOpponentBackground0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentPing0
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardOpponentBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentColumn6_0
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentConnection0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		xpos					1
	}
	ScoreboardOpponentColumn5_0
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn6_0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn4_0
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn5_0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn3_0
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn4_0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn2_0
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn3_0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn1_0
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn2_0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn0_0
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn1_0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}

	ScoreboardOpponentBackground1
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayer
		pin_to_sibling			ScoreboardOpponentBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
	}
	ScoreboardOpponentSelection1
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardOpponentBackground1
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentPlayerNumber1
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardOpponentBackground1
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentMic1
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardOpponentPlayerNumber1
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentStatus1
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		pin_to_sibling			ScoreboardOpponentMic1
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentArt1
	{
		ControlName				CNestedPanel
		InheritProperties 		ScoreboardPlayerArt
		pin_to_sibling			ScoreboardOpponentStatus1
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentLvl1
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardOpponentArt1
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentName1
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardOpponentLvl1
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentPartyLeader1
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardOpponentName1
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentConnection1
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardOpponentBackground1
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentPing1
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardOpponentBackground1
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentColumn6_1
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentConnection1
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		xpos					1
	}
	ScoreboardOpponentColumn5_1
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn6_1
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn4_1
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn5_1
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn3_1
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn4_1
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn2_1
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn3_1
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn1_1
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn2_1
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn0_1
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn1_1
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}

	ScoreboardOpponentBackground2
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayer
		pin_to_sibling			ScoreboardOpponentBackground1
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
	}
	ScoreboardOpponentSelection2
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardOpponentBackground2
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentPlayerNumber2
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardOpponentBackground2
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentMic2
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardOpponentPlayerNumber2
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentStatus2
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		pin_to_sibling			ScoreboardOpponentMic2
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentArt2
	{
		ControlName				CNestedPanel
		InheritProperties 		ScoreboardPlayerArt
		pin_to_sibling			ScoreboardOpponentStatus2
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentLvl2
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardOpponentArt2
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentName2
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardOpponentLvl2
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentPartyLeader2
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardOpponentName2
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentConnection2
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardOpponentBackground2
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentPing2
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardOpponentBackground2
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentColumn6_2
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentConnection2
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		xpos					1
	}
	ScoreboardOpponentColumn5_2
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn6_2
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn4_2
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn5_2
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn3_2
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn4_2
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn2_2
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn3_2
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn1_2
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn2_2
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn0_2
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn1_2
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}

	ScoreboardOpponentBackground3
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayer
		pin_to_sibling			ScoreboardOpponentBackground2
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
	}
	ScoreboardOpponentSelection3
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardOpponentBackground3
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentPlayerNumber3
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardOpponentBackground3
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentMic3
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardOpponentPlayerNumber3
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentStatus3
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		pin_to_sibling			ScoreboardOpponentMic3
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentArt3
	{
		ControlName				CNestedPanel
		InheritProperties 		ScoreboardPlayerArt
		pin_to_sibling			ScoreboardOpponentStatus3
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentLvl3
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardOpponentArt3
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentName3
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardOpponentLvl3
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentPartyLeader3
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardOpponentName3
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentConnection3
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardOpponentBackground3
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentPing3
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardOpponentBackground3
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentColumn6_3
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentConnection3
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		xpos					1
	}
	ScoreboardOpponentColumn5_3
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn6_3
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn4_3
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn5_3
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn3_3
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn4_3
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn2_3
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn3_3
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn1_3
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn2_3
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn0_3
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn1_3
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}

	ScoreboardOpponentBackground4
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayer
		pin_to_sibling			ScoreboardOpponentBackground3
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
	}
	ScoreboardOpponentSelection4
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardOpponentBackground4
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentPlayerNumber4
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardOpponentBackground4
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentMic4
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardOpponentPlayerNumber4
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentStatus4
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		pin_to_sibling			ScoreboardOpponentMic4
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentArt4
	{
		ControlName				CNestedPanel
		InheritProperties 		ScoreboardPlayerArt
		pin_to_sibling			ScoreboardOpponentStatus4
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentLvl4
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardOpponentArt4
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentName4
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardOpponentLvl4
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentPartyLeader4
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardOpponentName4
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentConnection4
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardOpponentBackground4
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentPing4
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardOpponentBackground4
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentColumn6_4
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentConnection4
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		xpos					1
	}
	ScoreboardOpponentColumn5_4
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn6_4
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn4_4
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn5_4
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn3_4
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn4_4
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn2_4
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn3_4
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn1_4
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn2_4
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn0_4
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn1_4
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}

	ScoreboardOpponentBackground5
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayer
		pin_to_sibling			ScoreboardOpponentBackground4
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
	}
	ScoreboardOpponentSelection5
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardOpponentBackground5
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentPlayerNumber5
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardOpponentBackground5
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentMic5
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardOpponentPlayerNumber5
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentStatus5
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		pin_to_sibling			ScoreboardOpponentMic5
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentArt5
	{
		ControlName				CNestedPanel
		InheritProperties 		ScoreboardPlayerArt
		pin_to_sibling			ScoreboardOpponentStatus5
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentLvl5
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardOpponentArt5
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentName5
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardOpponentLvl5
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentPartyLeader5
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardOpponentName5
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentConnection5
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardOpponentBackground5
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentPing5
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardOpponentBackground5
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentColumn6_5
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentConnection5
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		xpos					1
	}
	ScoreboardOpponentColumn5_5
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn6_5
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn4_5
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn5_5
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn3_5
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn4_5
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn2_5
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn3_5
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn1_5
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn2_5
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn0_5
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn1_5
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}

	ScoreboardOpponentBackground6
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayer
		pin_to_sibling			ScoreboardOpponentBackground5
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
	}
	ScoreboardOpponentSelection6
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardOpponentBackground6
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentPlayerNumber6
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardOpponentBackground6
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentMic6
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardOpponentPlayerNumber6
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentStatus6
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		pin_to_sibling			ScoreboardOpponentMic6
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentArt6
	{
		ControlName				CNestedPanel
		InheritProperties 		ScoreboardPlayerArt
		pin_to_sibling			ScoreboardOpponentStatus6
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentLvl6
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardOpponentArt6
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentName6
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardOpponentLvl6
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentPartyLeader6
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardOpponentName6
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentConnection6
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardOpponentBackground6
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentPing6
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardOpponentBackground6
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentColumn6_6
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentConnection6
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		xpos					1
	}
	ScoreboardOpponentColumn5_6
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn6_6
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn4_6
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn5_6
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn3_6
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn4_6
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn2_6
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn3_6
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn1_6
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn2_6
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn0_6
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn1_6
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}

	ScoreboardOpponentBackground7
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayer
		pin_to_sibling			ScoreboardOpponentBackground6
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
	}
	ScoreboardOpponentSelection7
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardOpponentBackground7
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentPlayerNumber7
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardOpponentBackground7
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentMic7
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardOpponentPlayerNumber7
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentStatus7
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		pin_to_sibling			ScoreboardOpponentMic7
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentArt7
	{
		ControlName				CNestedPanel
		InheritProperties 		ScoreboardPlayerArt
		pin_to_sibling			ScoreboardOpponentStatus7
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentLvl7
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardOpponentArt7
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentName7
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardOpponentLvl7
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentPartyLeader7
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardOpponentName7
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentConnection7
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardOpponentBackground7
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentPing7
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardOpponentBackground7
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentColumn6_7
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentConnection7
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		xpos					1
	}
	ScoreboardOpponentColumn5_7
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn6_7
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn4_7
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn5_7
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn3_7
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn4_7
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn2_7
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn3_7
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn1_7
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn2_7
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn0_7
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn1_7
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}

	ScoreboardOpponentBackground8
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayer
		pin_to_sibling			ScoreboardOpponentBackground7
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
	}
	ScoreboardOpponentSelection8
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardOpponentBackground8
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentPlayerNumber8
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardOpponentBackground8
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentMic8
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardOpponentPlayerNumber8
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentStatus8
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		pin_to_sibling			ScoreboardOpponentMic8
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentArt8
	{
		ControlName				CNestedPanel
		InheritProperties 		ScoreboardPlayerArt
		pin_to_sibling			ScoreboardOpponentStatus8
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentLvl8
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardOpponentArt8
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentName8
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardOpponentLvl8
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentPartyLeader8
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardOpponentName8
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentConnection8
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardOpponentBackground8
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentPing8
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardOpponentBackground8
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}
	ScoreboardOpponentColumn6_8
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentConnection8
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		xpos					1
	}
	ScoreboardOpponentColumn5_8
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn6_8
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn4_8
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn5_8
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn3_8
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn4_8
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn2_8
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn3_8
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn1_8
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn2_8
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}
	ScoreboardOpponentColumn0_8
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardOpponentColumn1_8
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
	}

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// R1Delta: compact layout for more than 9 players per team (up to 32), used by cl_scoreboard.nut instead
// of the stock rows above. The two teams sit side by side; rows are 10 units tall with ScoreboardColumnHeaderFont.

	ScoreboardCompactMyTeamConnectionIcon
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardColumnIcon
		xpos					0
		ypos					0
		wide					10
		tall					10
		image					"../ui/menu/scoreboard/sb_icon_ping"
		drawColor				"255 255 255 127"
	}
	ScoreboardCompactMyTeamColumnIcon6
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardColumnIcon
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactMyTeamColumnIcon5
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardColumnIcon
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactMyTeamColumnIcon4
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardColumnIcon
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactMyTeamColumnIcon3
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardColumnIcon
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactMyTeamColumnIcon2
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardColumnIcon
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactMyTeamColumnIcon1
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardColumnIcon
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactMyTeamColumnIcon0
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardColumnIcon
		xpos					0
		ypos					0
		wide					10
		tall					10
	}

	ScoreboardCompactEnemyTeamConnectionIcon
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardColumnIcon
		xpos					0
		ypos					0
		wide					10
		tall					10
		image					"../ui/menu/scoreboard/sb_icon_ping"
		drawColor				"255 255 255 127"
	}
	ScoreboardCompactEnemyTeamColumnIcon6
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardColumnIcon
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactEnemyTeamColumnIcon5
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardColumnIcon
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactEnemyTeamColumnIcon4
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardColumnIcon
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactEnemyTeamColumnIcon3
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardColumnIcon
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactEnemyTeamColumnIcon2
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardColumnIcon
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactEnemyTeamColumnIcon1
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardColumnIcon
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactEnemyTeamColumnIcon0
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardColumnIcon
		xpos					0
		ypos					0
		wide					10
		tall					10
	}

	// Friendly players, compact

	ScoreboardCompactTeammateBackground0
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardMyTeamScore
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		ypos					0
		wide					300
		tall					10
	}
	ScoreboardCompactTeammateSelection0
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactTeammatePlayerNumber0
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateMic0
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactTeammateStatus0
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateArt0
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactTeammateLvl0
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateName0
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactTeammatePartyLeader0
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactTeammateName0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactTeammateConnection0
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammatePing0
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn6_0
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn5_0
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn4_0
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn3_0
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn2_0
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn1_0
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn0_0
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactTeammateBackground1
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					1
		wide					300
		tall					10
	}
	ScoreboardCompactTeammateSelection1
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactTeammateBackground1
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactTeammatePlayerNumber1
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactTeammateBackground1
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateMic1
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactTeammateBackground1
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactTeammateStatus1
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateArt1
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactTeammateLvl1
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactTeammateBackground1
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateName1
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactTeammateBackground1
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactTeammatePartyLeader1
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactTeammateName1
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactTeammateConnection1
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactTeammateBackground1
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammatePing1
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactTeammateBackground1
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn6_1
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground1
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn5_1
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground1
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn4_1
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground1
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn3_1
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground1
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn2_1
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground1
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn1_1
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground1
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn0_1
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground1
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactTeammateBackground2
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					12
		wide					300
		tall					10
	}
	ScoreboardCompactTeammateSelection2
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactTeammateBackground2
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactTeammatePlayerNumber2
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactTeammateBackground2
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateMic2
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactTeammateBackground2
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactTeammateStatus2
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateArt2
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactTeammateLvl2
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactTeammateBackground2
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateName2
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactTeammateBackground2
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactTeammatePartyLeader2
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactTeammateName2
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactTeammateConnection2
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactTeammateBackground2
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammatePing2
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactTeammateBackground2
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn6_2
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground2
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn5_2
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground2
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn4_2
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground2
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn3_2
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground2
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn2_2
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground2
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn1_2
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground2
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn0_2
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground2
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactTeammateBackground3
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					23
		wide					300
		tall					10
	}
	ScoreboardCompactTeammateSelection3
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactTeammateBackground3
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactTeammatePlayerNumber3
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactTeammateBackground3
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateMic3
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactTeammateBackground3
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactTeammateStatus3
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateArt3
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactTeammateLvl3
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactTeammateBackground3
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateName3
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactTeammateBackground3
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactTeammatePartyLeader3
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactTeammateName3
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactTeammateConnection3
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactTeammateBackground3
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammatePing3
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactTeammateBackground3
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn6_3
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground3
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn5_3
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground3
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn4_3
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground3
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn3_3
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground3
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn2_3
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground3
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn1_3
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground3
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn0_3
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground3
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactTeammateBackground4
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					34
		wide					300
		tall					10
	}
	ScoreboardCompactTeammateSelection4
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactTeammateBackground4
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactTeammatePlayerNumber4
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactTeammateBackground4
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateMic4
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactTeammateBackground4
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactTeammateStatus4
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateArt4
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactTeammateLvl4
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactTeammateBackground4
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateName4
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactTeammateBackground4
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactTeammatePartyLeader4
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactTeammateName4
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactTeammateConnection4
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactTeammateBackground4
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammatePing4
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactTeammateBackground4
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn6_4
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground4
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn5_4
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground4
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn4_4
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground4
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn3_4
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground4
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn2_4
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground4
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn1_4
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground4
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn0_4
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground4
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactTeammateBackground5
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					45
		wide					300
		tall					10
	}
	ScoreboardCompactTeammateSelection5
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactTeammateBackground5
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactTeammatePlayerNumber5
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactTeammateBackground5
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateMic5
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactTeammateBackground5
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactTeammateStatus5
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateArt5
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactTeammateLvl5
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactTeammateBackground5
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateName5
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactTeammateBackground5
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactTeammatePartyLeader5
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactTeammateName5
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactTeammateConnection5
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactTeammateBackground5
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammatePing5
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactTeammateBackground5
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn6_5
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground5
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn5_5
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground5
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn4_5
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground5
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn3_5
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground5
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn2_5
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground5
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn1_5
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground5
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn0_5
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground5
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactTeammateBackground6
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					56
		wide					300
		tall					10
	}
	ScoreboardCompactTeammateSelection6
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactTeammateBackground6
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactTeammatePlayerNumber6
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactTeammateBackground6
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateMic6
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactTeammateBackground6
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactTeammateStatus6
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateArt6
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactTeammateLvl6
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactTeammateBackground6
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateName6
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactTeammateBackground6
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactTeammatePartyLeader6
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactTeammateName6
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactTeammateConnection6
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactTeammateBackground6
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammatePing6
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactTeammateBackground6
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn6_6
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground6
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn5_6
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground6
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn4_6
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground6
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn3_6
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground6
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn2_6
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground6
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn1_6
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground6
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn0_6
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground6
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactTeammateBackground7
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					67
		wide					300
		tall					10
	}
	ScoreboardCompactTeammateSelection7
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactTeammateBackground7
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactTeammatePlayerNumber7
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactTeammateBackground7
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateMic7
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactTeammateBackground7
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactTeammateStatus7
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateArt7
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactTeammateLvl7
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactTeammateBackground7
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateName7
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactTeammateBackground7
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactTeammatePartyLeader7
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactTeammateName7
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactTeammateConnection7
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactTeammateBackground7
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammatePing7
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactTeammateBackground7
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn6_7
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground7
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn5_7
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground7
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn4_7
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground7
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn3_7
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground7
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn2_7
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground7
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn1_7
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground7
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn0_7
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground7
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactTeammateBackground8
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					78
		wide					300
		tall					10
	}
	ScoreboardCompactTeammateSelection8
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactTeammateBackground8
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactTeammatePlayerNumber8
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactTeammateBackground8
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateMic8
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactTeammateBackground8
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactTeammateStatus8
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateArt8
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactTeammateLvl8
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactTeammateBackground8
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateName8
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactTeammateBackground8
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactTeammatePartyLeader8
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactTeammateName8
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactTeammateConnection8
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactTeammateBackground8
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammatePing8
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactTeammateBackground8
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn6_8
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground8
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn5_8
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground8
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn4_8
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground8
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn3_8
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground8
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn2_8
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground8
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn1_8
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground8
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn0_8
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground8
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactTeammateBackground9
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					89
		wide					300
		tall					10
	}
	ScoreboardCompactTeammateSelection9
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactTeammateBackground9
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactTeammatePlayerNumber9
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactTeammateBackground9
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateMic9
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactTeammateBackground9
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactTeammateStatus9
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateArt9
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactTeammateLvl9
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactTeammateBackground9
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateName9
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactTeammateBackground9
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactTeammatePartyLeader9
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactTeammateName9
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactTeammateConnection9
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactTeammateBackground9
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammatePing9
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactTeammateBackground9
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn6_9
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground9
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn5_9
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground9
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn4_9
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground9
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn3_9
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground9
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn2_9
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground9
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn1_9
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground9
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn0_9
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground9
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactTeammateBackground10
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					100
		wide					300
		tall					10
	}
	ScoreboardCompactTeammateSelection10
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactTeammateBackground10
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactTeammatePlayerNumber10
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactTeammateBackground10
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateMic10
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactTeammateBackground10
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactTeammateStatus10
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateArt10
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactTeammateLvl10
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactTeammateBackground10
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateName10
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactTeammateBackground10
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactTeammatePartyLeader10
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactTeammateName10
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactTeammateConnection10
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactTeammateBackground10
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammatePing10
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactTeammateBackground10
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn6_10
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground10
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn5_10
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground10
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn4_10
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground10
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn3_10
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground10
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn2_10
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground10
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn1_10
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground10
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn0_10
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground10
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactTeammateBackground11
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					111
		wide					300
		tall					10
	}
	ScoreboardCompactTeammateSelection11
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactTeammateBackground11
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactTeammatePlayerNumber11
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactTeammateBackground11
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateMic11
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactTeammateBackground11
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactTeammateStatus11
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateArt11
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactTeammateLvl11
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactTeammateBackground11
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateName11
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactTeammateBackground11
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactTeammatePartyLeader11
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactTeammateName11
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactTeammateConnection11
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactTeammateBackground11
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammatePing11
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactTeammateBackground11
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn6_11
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground11
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn5_11
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground11
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn4_11
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground11
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn3_11
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground11
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn2_11
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground11
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn1_11
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground11
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn0_11
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground11
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactTeammateBackground12
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					122
		wide					300
		tall					10
	}
	ScoreboardCompactTeammateSelection12
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactTeammateBackground12
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactTeammatePlayerNumber12
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactTeammateBackground12
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateMic12
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactTeammateBackground12
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactTeammateStatus12
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateArt12
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactTeammateLvl12
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactTeammateBackground12
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateName12
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactTeammateBackground12
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactTeammatePartyLeader12
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactTeammateName12
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactTeammateConnection12
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactTeammateBackground12
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammatePing12
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactTeammateBackground12
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn6_12
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground12
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn5_12
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground12
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn4_12
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground12
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn3_12
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground12
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn2_12
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground12
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn1_12
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground12
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn0_12
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground12
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactTeammateBackground13
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					133
		wide					300
		tall					10
	}
	ScoreboardCompactTeammateSelection13
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactTeammateBackground13
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactTeammatePlayerNumber13
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactTeammateBackground13
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateMic13
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactTeammateBackground13
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactTeammateStatus13
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateArt13
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactTeammateLvl13
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactTeammateBackground13
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateName13
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactTeammateBackground13
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactTeammatePartyLeader13
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactTeammateName13
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactTeammateConnection13
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactTeammateBackground13
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammatePing13
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactTeammateBackground13
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn6_13
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground13
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn5_13
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground13
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn4_13
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground13
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn3_13
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground13
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn2_13
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground13
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn1_13
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground13
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn0_13
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground13
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactTeammateBackground14
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					144
		wide					300
		tall					10
	}
	ScoreboardCompactTeammateSelection14
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactTeammateBackground14
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactTeammatePlayerNumber14
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactTeammateBackground14
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateMic14
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactTeammateBackground14
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactTeammateStatus14
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateArt14
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactTeammateLvl14
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactTeammateBackground14
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateName14
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactTeammateBackground14
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactTeammatePartyLeader14
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactTeammateName14
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactTeammateConnection14
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactTeammateBackground14
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammatePing14
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactTeammateBackground14
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn6_14
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground14
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn5_14
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground14
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn4_14
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground14
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn3_14
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground14
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn2_14
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground14
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn1_14
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground14
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn0_14
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground14
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactTeammateBackground15
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					155
		wide					300
		tall					10
	}
	ScoreboardCompactTeammateSelection15
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactTeammateBackground15
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactTeammatePlayerNumber15
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactTeammateBackground15
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateMic15
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactTeammateBackground15
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactTeammateStatus15
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateArt15
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactTeammateLvl15
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactTeammateBackground15
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateName15
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactTeammateBackground15
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactTeammatePartyLeader15
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactTeammateName15
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactTeammateConnection15
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactTeammateBackground15
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammatePing15
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactTeammateBackground15
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn6_15
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground15
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn5_15
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground15
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn4_15
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground15
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn3_15
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground15
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn2_15
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground15
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn1_15
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground15
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn0_15
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground15
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactTeammateBackground16
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					166
		wide					300
		tall					10
	}
	ScoreboardCompactTeammateSelection16
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactTeammateBackground16
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactTeammatePlayerNumber16
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactTeammateBackground16
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateMic16
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactTeammateBackground16
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactTeammateStatus16
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateArt16
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactTeammateLvl16
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactTeammateBackground16
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateName16
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactTeammateBackground16
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactTeammatePartyLeader16
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactTeammateName16
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactTeammateConnection16
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactTeammateBackground16
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammatePing16
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactTeammateBackground16
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn6_16
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground16
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn5_16
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground16
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn4_16
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground16
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn3_16
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground16
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn2_16
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground16
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn1_16
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground16
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn0_16
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground16
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactTeammateBackground17
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					177
		wide					300
		tall					10
	}
	ScoreboardCompactTeammateSelection17
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactTeammateBackground17
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactTeammatePlayerNumber17
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactTeammateBackground17
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateMic17
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactTeammateBackground17
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactTeammateStatus17
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateArt17
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactTeammateLvl17
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactTeammateBackground17
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateName17
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactTeammateBackground17
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactTeammatePartyLeader17
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactTeammateName17
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactTeammateConnection17
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactTeammateBackground17
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammatePing17
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactTeammateBackground17
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn6_17
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground17
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn5_17
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground17
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn4_17
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground17
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn3_17
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground17
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn2_17
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground17
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn1_17
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground17
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn0_17
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground17
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactTeammateBackground18
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					188
		wide					300
		tall					10
	}
	ScoreboardCompactTeammateSelection18
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactTeammateBackground18
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactTeammatePlayerNumber18
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactTeammateBackground18
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateMic18
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactTeammateBackground18
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactTeammateStatus18
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateArt18
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactTeammateLvl18
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactTeammateBackground18
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateName18
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactTeammateBackground18
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactTeammatePartyLeader18
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactTeammateName18
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactTeammateConnection18
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactTeammateBackground18
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammatePing18
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactTeammateBackground18
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn6_18
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground18
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn5_18
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground18
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn4_18
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground18
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn3_18
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground18
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn2_18
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground18
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn1_18
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground18
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn0_18
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground18
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactTeammateBackground19
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					199
		wide					300
		tall					10
	}
	ScoreboardCompactTeammateSelection19
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactTeammateBackground19
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactTeammatePlayerNumber19
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactTeammateBackground19
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateMic19
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactTeammateBackground19
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactTeammateStatus19
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateArt19
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactTeammateLvl19
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactTeammateBackground19
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateName19
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactTeammateBackground19
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactTeammatePartyLeader19
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactTeammateName19
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactTeammateConnection19
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactTeammateBackground19
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammatePing19
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactTeammateBackground19
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn6_19
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground19
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn5_19
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground19
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn4_19
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground19
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn3_19
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground19
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn2_19
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground19
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn1_19
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground19
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn0_19
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground19
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactTeammateBackground20
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					210
		wide					300
		tall					10
	}
	ScoreboardCompactTeammateSelection20
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactTeammateBackground20
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactTeammatePlayerNumber20
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactTeammateBackground20
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateMic20
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactTeammateBackground20
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactTeammateStatus20
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateArt20
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactTeammateLvl20
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactTeammateBackground20
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateName20
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactTeammateBackground20
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactTeammatePartyLeader20
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactTeammateName20
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactTeammateConnection20
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactTeammateBackground20
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammatePing20
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactTeammateBackground20
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn6_20
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground20
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn5_20
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground20
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn4_20
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground20
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn3_20
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground20
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn2_20
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground20
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn1_20
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground20
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn0_20
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground20
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactTeammateBackground21
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					221
		wide					300
		tall					10
	}
	ScoreboardCompactTeammateSelection21
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactTeammateBackground21
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactTeammatePlayerNumber21
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactTeammateBackground21
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateMic21
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactTeammateBackground21
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactTeammateStatus21
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateArt21
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactTeammateLvl21
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactTeammateBackground21
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateName21
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactTeammateBackground21
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactTeammatePartyLeader21
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactTeammateName21
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactTeammateConnection21
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactTeammateBackground21
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammatePing21
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactTeammateBackground21
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn6_21
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground21
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn5_21
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground21
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn4_21
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground21
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn3_21
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground21
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn2_21
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground21
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn1_21
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground21
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn0_21
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground21
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactTeammateBackground22
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					232
		wide					300
		tall					10
	}
	ScoreboardCompactTeammateSelection22
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactTeammateBackground22
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactTeammatePlayerNumber22
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactTeammateBackground22
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateMic22
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactTeammateBackground22
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactTeammateStatus22
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateArt22
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactTeammateLvl22
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactTeammateBackground22
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateName22
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactTeammateBackground22
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactTeammatePartyLeader22
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactTeammateName22
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactTeammateConnection22
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactTeammateBackground22
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammatePing22
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactTeammateBackground22
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn6_22
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground22
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn5_22
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground22
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn4_22
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground22
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn3_22
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground22
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn2_22
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground22
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn1_22
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground22
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn0_22
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground22
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactTeammateBackground23
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					243
		wide					300
		tall					10
	}
	ScoreboardCompactTeammateSelection23
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactTeammateBackground23
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactTeammatePlayerNumber23
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactTeammateBackground23
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateMic23
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactTeammateBackground23
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactTeammateStatus23
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateArt23
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactTeammateLvl23
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactTeammateBackground23
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateName23
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactTeammateBackground23
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactTeammatePartyLeader23
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactTeammateName23
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactTeammateConnection23
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactTeammateBackground23
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammatePing23
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactTeammateBackground23
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn6_23
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground23
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn5_23
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground23
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn4_23
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground23
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn3_23
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground23
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn2_23
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground23
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn1_23
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground23
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn0_23
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground23
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactTeammateBackground24
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					254
		wide					300
		tall					10
	}
	ScoreboardCompactTeammateSelection24
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactTeammateBackground24
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactTeammatePlayerNumber24
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactTeammateBackground24
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateMic24
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactTeammateBackground24
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactTeammateStatus24
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateArt24
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactTeammateLvl24
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactTeammateBackground24
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateName24
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactTeammateBackground24
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactTeammatePartyLeader24
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactTeammateName24
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactTeammateConnection24
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactTeammateBackground24
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammatePing24
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactTeammateBackground24
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn6_24
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground24
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn5_24
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground24
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn4_24
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground24
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn3_24
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground24
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn2_24
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground24
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn1_24
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground24
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn0_24
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground24
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactTeammateBackground25
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					265
		wide					300
		tall					10
	}
	ScoreboardCompactTeammateSelection25
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactTeammateBackground25
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactTeammatePlayerNumber25
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactTeammateBackground25
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateMic25
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactTeammateBackground25
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactTeammateStatus25
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateArt25
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactTeammateLvl25
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactTeammateBackground25
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateName25
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactTeammateBackground25
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactTeammatePartyLeader25
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactTeammateName25
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactTeammateConnection25
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactTeammateBackground25
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammatePing25
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactTeammateBackground25
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn6_25
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground25
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn5_25
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground25
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn4_25
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground25
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn3_25
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground25
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn2_25
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground25
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn1_25
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground25
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn0_25
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground25
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactTeammateBackground26
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					276
		wide					300
		tall					10
	}
	ScoreboardCompactTeammateSelection26
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactTeammateBackground26
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactTeammatePlayerNumber26
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactTeammateBackground26
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateMic26
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactTeammateBackground26
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactTeammateStatus26
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateArt26
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactTeammateLvl26
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactTeammateBackground26
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateName26
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactTeammateBackground26
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactTeammatePartyLeader26
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactTeammateName26
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactTeammateConnection26
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactTeammateBackground26
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammatePing26
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactTeammateBackground26
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn6_26
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground26
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn5_26
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground26
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn4_26
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground26
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn3_26
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground26
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn2_26
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground26
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn1_26
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground26
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn0_26
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground26
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactTeammateBackground27
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					287
		wide					300
		tall					10
	}
	ScoreboardCompactTeammateSelection27
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactTeammateBackground27
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactTeammatePlayerNumber27
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactTeammateBackground27
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateMic27
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactTeammateBackground27
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactTeammateStatus27
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateArt27
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactTeammateLvl27
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactTeammateBackground27
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateName27
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactTeammateBackground27
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactTeammatePartyLeader27
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactTeammateName27
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactTeammateConnection27
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactTeammateBackground27
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammatePing27
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactTeammateBackground27
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn6_27
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground27
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn5_27
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground27
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn4_27
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground27
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn3_27
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground27
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn2_27
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground27
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn1_27
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground27
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn0_27
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground27
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactTeammateBackground28
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					298
		wide					300
		tall					10
	}
	ScoreboardCompactTeammateSelection28
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactTeammateBackground28
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactTeammatePlayerNumber28
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactTeammateBackground28
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateMic28
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactTeammateBackground28
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactTeammateStatus28
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateArt28
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactTeammateLvl28
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactTeammateBackground28
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateName28
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactTeammateBackground28
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactTeammatePartyLeader28
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactTeammateName28
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactTeammateConnection28
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactTeammateBackground28
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammatePing28
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactTeammateBackground28
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn6_28
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground28
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn5_28
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground28
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn4_28
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground28
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn3_28
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground28
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn2_28
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground28
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn1_28
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground28
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn0_28
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground28
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactTeammateBackground29
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					309
		wide					300
		tall					10
	}
	ScoreboardCompactTeammateSelection29
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactTeammateBackground29
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactTeammatePlayerNumber29
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactTeammateBackground29
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateMic29
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactTeammateBackground29
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactTeammateStatus29
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateArt29
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactTeammateLvl29
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactTeammateBackground29
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateName29
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactTeammateBackground29
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactTeammatePartyLeader29
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactTeammateName29
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactTeammateConnection29
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactTeammateBackground29
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammatePing29
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactTeammateBackground29
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn6_29
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground29
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn5_29
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground29
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn4_29
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground29
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn3_29
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground29
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn2_29
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground29
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn1_29
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground29
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn0_29
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground29
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactTeammateBackground30
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					320
		wide					300
		tall					10
	}
	ScoreboardCompactTeammateSelection30
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactTeammateBackground30
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactTeammatePlayerNumber30
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactTeammateBackground30
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateMic30
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactTeammateBackground30
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactTeammateStatus30
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateArt30
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactTeammateLvl30
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactTeammateBackground30
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateName30
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactTeammateBackground30
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactTeammatePartyLeader30
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactTeammateName30
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactTeammateConnection30
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactTeammateBackground30
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammatePing30
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactTeammateBackground30
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn6_30
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground30
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn5_30
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground30
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn4_30
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground30
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn3_30
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground30
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn2_30
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground30
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn1_30
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground30
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn0_30
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground30
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactTeammateBackground31
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					331
		wide					300
		tall					10
	}
	ScoreboardCompactTeammateSelection31
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactTeammateBackground31
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactTeammatePlayerNumber31
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactTeammateBackground31
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateMic31
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactTeammateBackground31
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactTeammateStatus31
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactTeammateArt31
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactTeammateLvl31
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactTeammateBackground31
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateName31
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactTeammateBackground31
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactTeammatePartyLeader31
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactTeammateName31
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactTeammateConnection31
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactTeammateBackground31
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammatePing31
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactTeammateBackground31
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn6_31
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground31
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn5_31
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground31
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn4_31
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground31
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn3_31
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground31
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn2_31
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground31
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn1_31
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground31
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactTeammateColumn0_31
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactTeammateBackground31
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	// Enemy players, compact

	ScoreboardCompactOpponentBackground0
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayer
		pin_to_sibling			ScoreboardEnemyTeamScore
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		ypos					0
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentSelection0
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentPlayerNumber0
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentMic0
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactOpponentStatus0
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentArt0
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactOpponentLvl0
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentName0
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactOpponentPartyLeader0
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactOpponentName0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactOpponentConnection0
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentPing0
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn6_0
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn5_0
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn4_0
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn3_0
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn2_0
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn1_0
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn0_0
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactOpponentBackground1
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					1
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentSelection1
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactOpponentBackground1
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentPlayerNumber1
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactOpponentBackground1
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentMic1
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactOpponentBackground1
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactOpponentStatus1
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentArt1
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactOpponentLvl1
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactOpponentBackground1
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentName1
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactOpponentBackground1
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactOpponentPartyLeader1
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactOpponentName1
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactOpponentConnection1
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactOpponentBackground1
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentPing1
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactOpponentBackground1
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn6_1
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground1
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn5_1
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground1
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn4_1
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground1
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn3_1
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground1
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn2_1
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground1
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn1_1
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground1
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn0_1
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground1
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactOpponentBackground2
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					12
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentSelection2
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactOpponentBackground2
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentPlayerNumber2
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactOpponentBackground2
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentMic2
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactOpponentBackground2
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactOpponentStatus2
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentArt2
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactOpponentLvl2
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactOpponentBackground2
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentName2
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactOpponentBackground2
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactOpponentPartyLeader2
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactOpponentName2
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactOpponentConnection2
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactOpponentBackground2
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentPing2
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactOpponentBackground2
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn6_2
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground2
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn5_2
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground2
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn4_2
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground2
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn3_2
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground2
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn2_2
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground2
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn1_2
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground2
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn0_2
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground2
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactOpponentBackground3
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					23
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentSelection3
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactOpponentBackground3
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentPlayerNumber3
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactOpponentBackground3
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentMic3
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactOpponentBackground3
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactOpponentStatus3
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentArt3
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactOpponentLvl3
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactOpponentBackground3
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentName3
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactOpponentBackground3
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactOpponentPartyLeader3
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactOpponentName3
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactOpponentConnection3
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactOpponentBackground3
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentPing3
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactOpponentBackground3
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn6_3
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground3
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn5_3
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground3
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn4_3
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground3
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn3_3
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground3
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn2_3
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground3
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn1_3
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground3
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn0_3
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground3
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactOpponentBackground4
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					34
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentSelection4
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactOpponentBackground4
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentPlayerNumber4
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactOpponentBackground4
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentMic4
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactOpponentBackground4
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactOpponentStatus4
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentArt4
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactOpponentLvl4
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactOpponentBackground4
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentName4
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactOpponentBackground4
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactOpponentPartyLeader4
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactOpponentName4
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactOpponentConnection4
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactOpponentBackground4
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentPing4
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactOpponentBackground4
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn6_4
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground4
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn5_4
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground4
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn4_4
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground4
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn3_4
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground4
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn2_4
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground4
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn1_4
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground4
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn0_4
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground4
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactOpponentBackground5
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					45
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentSelection5
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactOpponentBackground5
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentPlayerNumber5
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactOpponentBackground5
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentMic5
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactOpponentBackground5
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactOpponentStatus5
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentArt5
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactOpponentLvl5
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactOpponentBackground5
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentName5
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactOpponentBackground5
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactOpponentPartyLeader5
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactOpponentName5
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactOpponentConnection5
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactOpponentBackground5
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentPing5
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactOpponentBackground5
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn6_5
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground5
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn5_5
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground5
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn4_5
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground5
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn3_5
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground5
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn2_5
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground5
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn1_5
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground5
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn0_5
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground5
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactOpponentBackground6
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					56
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentSelection6
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactOpponentBackground6
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentPlayerNumber6
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactOpponentBackground6
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentMic6
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactOpponentBackground6
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactOpponentStatus6
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentArt6
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactOpponentLvl6
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactOpponentBackground6
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentName6
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactOpponentBackground6
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactOpponentPartyLeader6
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactOpponentName6
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactOpponentConnection6
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactOpponentBackground6
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentPing6
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactOpponentBackground6
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn6_6
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground6
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn5_6
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground6
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn4_6
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground6
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn3_6
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground6
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn2_6
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground6
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn1_6
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground6
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn0_6
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground6
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactOpponentBackground7
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					67
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentSelection7
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactOpponentBackground7
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentPlayerNumber7
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactOpponentBackground7
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentMic7
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactOpponentBackground7
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactOpponentStatus7
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentArt7
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactOpponentLvl7
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactOpponentBackground7
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentName7
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactOpponentBackground7
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactOpponentPartyLeader7
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactOpponentName7
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactOpponentConnection7
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactOpponentBackground7
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentPing7
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactOpponentBackground7
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn6_7
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground7
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn5_7
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground7
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn4_7
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground7
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn3_7
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground7
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn2_7
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground7
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn1_7
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground7
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn0_7
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground7
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactOpponentBackground8
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					78
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentSelection8
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactOpponentBackground8
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentPlayerNumber8
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactOpponentBackground8
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentMic8
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactOpponentBackground8
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactOpponentStatus8
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentArt8
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactOpponentLvl8
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactOpponentBackground8
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentName8
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactOpponentBackground8
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactOpponentPartyLeader8
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactOpponentName8
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactOpponentConnection8
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactOpponentBackground8
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentPing8
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactOpponentBackground8
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn6_8
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground8
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn5_8
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground8
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn4_8
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground8
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn3_8
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground8
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn2_8
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground8
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn1_8
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground8
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn0_8
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground8
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactOpponentBackground9
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					89
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentSelection9
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactOpponentBackground9
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentPlayerNumber9
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactOpponentBackground9
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentMic9
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactOpponentBackground9
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactOpponentStatus9
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentArt9
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactOpponentLvl9
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactOpponentBackground9
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentName9
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactOpponentBackground9
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactOpponentPartyLeader9
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactOpponentName9
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactOpponentConnection9
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactOpponentBackground9
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentPing9
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactOpponentBackground9
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn6_9
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground9
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn5_9
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground9
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn4_9
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground9
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn3_9
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground9
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn2_9
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground9
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn1_9
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground9
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn0_9
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground9
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactOpponentBackground10
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					100
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentSelection10
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactOpponentBackground10
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentPlayerNumber10
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactOpponentBackground10
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentMic10
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactOpponentBackground10
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactOpponentStatus10
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentArt10
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactOpponentLvl10
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactOpponentBackground10
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentName10
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactOpponentBackground10
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactOpponentPartyLeader10
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactOpponentName10
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactOpponentConnection10
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactOpponentBackground10
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentPing10
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactOpponentBackground10
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn6_10
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground10
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn5_10
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground10
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn4_10
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground10
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn3_10
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground10
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn2_10
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground10
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn1_10
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground10
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn0_10
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground10
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactOpponentBackground11
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					111
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentSelection11
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactOpponentBackground11
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentPlayerNumber11
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactOpponentBackground11
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentMic11
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactOpponentBackground11
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactOpponentStatus11
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentArt11
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactOpponentLvl11
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactOpponentBackground11
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentName11
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactOpponentBackground11
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactOpponentPartyLeader11
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactOpponentName11
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactOpponentConnection11
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactOpponentBackground11
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentPing11
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactOpponentBackground11
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn6_11
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground11
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn5_11
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground11
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn4_11
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground11
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn3_11
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground11
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn2_11
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground11
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn1_11
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground11
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn0_11
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground11
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactOpponentBackground12
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					122
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentSelection12
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactOpponentBackground12
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentPlayerNumber12
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactOpponentBackground12
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentMic12
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactOpponentBackground12
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactOpponentStatus12
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentArt12
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactOpponentLvl12
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactOpponentBackground12
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentName12
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactOpponentBackground12
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactOpponentPartyLeader12
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactOpponentName12
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactOpponentConnection12
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactOpponentBackground12
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentPing12
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactOpponentBackground12
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn6_12
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground12
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn5_12
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground12
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn4_12
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground12
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn3_12
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground12
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn2_12
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground12
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn1_12
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground12
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn0_12
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground12
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactOpponentBackground13
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					133
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentSelection13
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactOpponentBackground13
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentPlayerNumber13
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactOpponentBackground13
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentMic13
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactOpponentBackground13
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactOpponentStatus13
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentArt13
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactOpponentLvl13
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactOpponentBackground13
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentName13
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactOpponentBackground13
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactOpponentPartyLeader13
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactOpponentName13
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactOpponentConnection13
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactOpponentBackground13
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentPing13
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactOpponentBackground13
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn6_13
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground13
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn5_13
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground13
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn4_13
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground13
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn3_13
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground13
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn2_13
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground13
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn1_13
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground13
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn0_13
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground13
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactOpponentBackground14
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					144
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentSelection14
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactOpponentBackground14
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentPlayerNumber14
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactOpponentBackground14
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentMic14
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactOpponentBackground14
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactOpponentStatus14
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentArt14
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactOpponentLvl14
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactOpponentBackground14
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentName14
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactOpponentBackground14
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactOpponentPartyLeader14
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactOpponentName14
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactOpponentConnection14
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactOpponentBackground14
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentPing14
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactOpponentBackground14
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn6_14
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground14
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn5_14
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground14
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn4_14
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground14
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn3_14
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground14
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn2_14
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground14
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn1_14
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground14
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn0_14
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground14
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactOpponentBackground15
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					155
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentSelection15
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactOpponentBackground15
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentPlayerNumber15
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactOpponentBackground15
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentMic15
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactOpponentBackground15
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactOpponentStatus15
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentArt15
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactOpponentLvl15
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactOpponentBackground15
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentName15
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactOpponentBackground15
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactOpponentPartyLeader15
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactOpponentName15
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactOpponentConnection15
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactOpponentBackground15
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentPing15
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactOpponentBackground15
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn6_15
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground15
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn5_15
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground15
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn4_15
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground15
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn3_15
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground15
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn2_15
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground15
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn1_15
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground15
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn0_15
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground15
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactOpponentBackground16
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					166
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentSelection16
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactOpponentBackground16
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentPlayerNumber16
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactOpponentBackground16
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentMic16
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactOpponentBackground16
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactOpponentStatus16
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentArt16
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactOpponentLvl16
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactOpponentBackground16
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentName16
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactOpponentBackground16
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactOpponentPartyLeader16
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactOpponentName16
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactOpponentConnection16
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactOpponentBackground16
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentPing16
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactOpponentBackground16
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn6_16
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground16
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn5_16
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground16
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn4_16
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground16
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn3_16
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground16
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn2_16
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground16
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn1_16
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground16
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn0_16
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground16
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactOpponentBackground17
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					177
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentSelection17
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactOpponentBackground17
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentPlayerNumber17
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactOpponentBackground17
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentMic17
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactOpponentBackground17
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactOpponentStatus17
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentArt17
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactOpponentLvl17
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactOpponentBackground17
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentName17
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactOpponentBackground17
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactOpponentPartyLeader17
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactOpponentName17
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactOpponentConnection17
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactOpponentBackground17
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentPing17
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactOpponentBackground17
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn6_17
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground17
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn5_17
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground17
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn4_17
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground17
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn3_17
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground17
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn2_17
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground17
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn1_17
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground17
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn0_17
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground17
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactOpponentBackground18
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					188
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentSelection18
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactOpponentBackground18
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentPlayerNumber18
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactOpponentBackground18
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentMic18
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactOpponentBackground18
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactOpponentStatus18
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentArt18
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactOpponentLvl18
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactOpponentBackground18
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentName18
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactOpponentBackground18
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactOpponentPartyLeader18
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactOpponentName18
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactOpponentConnection18
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactOpponentBackground18
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentPing18
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactOpponentBackground18
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn6_18
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground18
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn5_18
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground18
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn4_18
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground18
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn3_18
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground18
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn2_18
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground18
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn1_18
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground18
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn0_18
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground18
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactOpponentBackground19
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					199
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentSelection19
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactOpponentBackground19
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentPlayerNumber19
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactOpponentBackground19
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentMic19
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactOpponentBackground19
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactOpponentStatus19
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentArt19
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactOpponentLvl19
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactOpponentBackground19
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentName19
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactOpponentBackground19
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactOpponentPartyLeader19
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactOpponentName19
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactOpponentConnection19
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactOpponentBackground19
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentPing19
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactOpponentBackground19
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn6_19
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground19
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn5_19
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground19
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn4_19
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground19
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn3_19
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground19
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn2_19
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground19
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn1_19
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground19
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn0_19
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground19
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactOpponentBackground20
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					210
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentSelection20
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactOpponentBackground20
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentPlayerNumber20
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactOpponentBackground20
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentMic20
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactOpponentBackground20
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactOpponentStatus20
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentArt20
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactOpponentLvl20
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactOpponentBackground20
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentName20
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactOpponentBackground20
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactOpponentPartyLeader20
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactOpponentName20
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactOpponentConnection20
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactOpponentBackground20
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentPing20
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactOpponentBackground20
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn6_20
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground20
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn5_20
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground20
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn4_20
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground20
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn3_20
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground20
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn2_20
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground20
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn1_20
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground20
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn0_20
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground20
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactOpponentBackground21
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					221
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentSelection21
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactOpponentBackground21
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentPlayerNumber21
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactOpponentBackground21
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentMic21
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactOpponentBackground21
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactOpponentStatus21
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentArt21
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactOpponentLvl21
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactOpponentBackground21
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentName21
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactOpponentBackground21
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactOpponentPartyLeader21
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactOpponentName21
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactOpponentConnection21
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactOpponentBackground21
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentPing21
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactOpponentBackground21
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn6_21
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground21
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn5_21
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground21
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn4_21
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground21
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn3_21
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground21
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn2_21
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground21
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn1_21
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground21
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn0_21
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground21
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactOpponentBackground22
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					232
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentSelection22
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactOpponentBackground22
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentPlayerNumber22
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactOpponentBackground22
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentMic22
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactOpponentBackground22
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactOpponentStatus22
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentArt22
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactOpponentLvl22
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactOpponentBackground22
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentName22
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactOpponentBackground22
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactOpponentPartyLeader22
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactOpponentName22
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactOpponentConnection22
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactOpponentBackground22
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentPing22
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactOpponentBackground22
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn6_22
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground22
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn5_22
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground22
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn4_22
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground22
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn3_22
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground22
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn2_22
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground22
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn1_22
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground22
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn0_22
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground22
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactOpponentBackground23
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					243
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentSelection23
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactOpponentBackground23
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentPlayerNumber23
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactOpponentBackground23
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentMic23
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactOpponentBackground23
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactOpponentStatus23
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentArt23
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactOpponentLvl23
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactOpponentBackground23
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentName23
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactOpponentBackground23
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactOpponentPartyLeader23
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactOpponentName23
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactOpponentConnection23
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactOpponentBackground23
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentPing23
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactOpponentBackground23
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn6_23
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground23
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn5_23
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground23
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn4_23
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground23
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn3_23
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground23
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn2_23
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground23
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn1_23
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground23
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn0_23
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground23
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactOpponentBackground24
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					254
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentSelection24
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactOpponentBackground24
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentPlayerNumber24
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactOpponentBackground24
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentMic24
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactOpponentBackground24
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactOpponentStatus24
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentArt24
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactOpponentLvl24
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactOpponentBackground24
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentName24
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactOpponentBackground24
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactOpponentPartyLeader24
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactOpponentName24
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactOpponentConnection24
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactOpponentBackground24
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentPing24
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactOpponentBackground24
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn6_24
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground24
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn5_24
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground24
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn4_24
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground24
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn3_24
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground24
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn2_24
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground24
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn1_24
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground24
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn0_24
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground24
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactOpponentBackground25
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					265
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentSelection25
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactOpponentBackground25
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentPlayerNumber25
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactOpponentBackground25
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentMic25
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactOpponentBackground25
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactOpponentStatus25
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentArt25
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactOpponentLvl25
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactOpponentBackground25
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentName25
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactOpponentBackground25
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactOpponentPartyLeader25
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactOpponentName25
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactOpponentConnection25
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactOpponentBackground25
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentPing25
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactOpponentBackground25
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn6_25
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground25
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn5_25
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground25
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn4_25
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground25
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn3_25
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground25
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn2_25
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground25
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn1_25
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground25
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn0_25
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground25
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactOpponentBackground26
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					276
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentSelection26
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactOpponentBackground26
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentPlayerNumber26
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactOpponentBackground26
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentMic26
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactOpponentBackground26
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactOpponentStatus26
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentArt26
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactOpponentLvl26
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactOpponentBackground26
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentName26
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactOpponentBackground26
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactOpponentPartyLeader26
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactOpponentName26
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactOpponentConnection26
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactOpponentBackground26
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentPing26
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactOpponentBackground26
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn6_26
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground26
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn5_26
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground26
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn4_26
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground26
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn3_26
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground26
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn2_26
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground26
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn1_26
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground26
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn0_26
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground26
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactOpponentBackground27
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					287
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentSelection27
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactOpponentBackground27
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentPlayerNumber27
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactOpponentBackground27
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentMic27
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactOpponentBackground27
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactOpponentStatus27
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentArt27
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactOpponentLvl27
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactOpponentBackground27
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentName27
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactOpponentBackground27
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactOpponentPartyLeader27
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactOpponentName27
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactOpponentConnection27
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactOpponentBackground27
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentPing27
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactOpponentBackground27
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn6_27
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground27
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn5_27
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground27
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn4_27
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground27
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn3_27
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground27
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn2_27
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground27
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn1_27
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground27
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn0_27
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground27
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactOpponentBackground28
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					298
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentSelection28
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactOpponentBackground28
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentPlayerNumber28
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactOpponentBackground28
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentMic28
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactOpponentBackground28
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactOpponentStatus28
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentArt28
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactOpponentLvl28
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactOpponentBackground28
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentName28
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactOpponentBackground28
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactOpponentPartyLeader28
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactOpponentName28
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactOpponentConnection28
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactOpponentBackground28
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentPing28
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactOpponentBackground28
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn6_28
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground28
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn5_28
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground28
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn4_28
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground28
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn3_28
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground28
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn2_28
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground28
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn1_28
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground28
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn0_28
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground28
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactOpponentBackground29
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					309
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentSelection29
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactOpponentBackground29
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentPlayerNumber29
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactOpponentBackground29
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentMic29
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactOpponentBackground29
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactOpponentStatus29
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentArt29
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactOpponentLvl29
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactOpponentBackground29
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentName29
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactOpponentBackground29
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactOpponentPartyLeader29
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactOpponentName29
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactOpponentConnection29
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactOpponentBackground29
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentPing29
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactOpponentBackground29
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn6_29
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground29
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn5_29
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground29
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn4_29
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground29
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn3_29
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground29
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn2_29
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground29
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn1_29
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground29
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn0_29
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground29
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactOpponentBackground30
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					320
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentSelection30
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactOpponentBackground30
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentPlayerNumber30
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactOpponentBackground30
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentMic30
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactOpponentBackground30
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactOpponentStatus30
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentArt30
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactOpponentLvl30
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactOpponentBackground30
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentName30
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactOpponentBackground30
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactOpponentPartyLeader30
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactOpponentName30
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactOpponentConnection30
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactOpponentBackground30
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentPing30
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactOpponentBackground30
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn6_30
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground30
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn5_30
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground30
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn4_30
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground30
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn3_30
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground30
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn2_30
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground30
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn1_30
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground30
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn0_30
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground30
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

	ScoreboardCompactOpponentBackground31
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayer
		pin_to_sibling			ScoreboardCompactOpponentBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		xpos					0
		ypos					331
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentSelection31
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerSelection
		pin_to_sibling			ScoreboardCompactOpponentBackground31
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					300
		tall					10
	}
	ScoreboardCompactOpponentPlayerNumber31
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerNumber
		pin_to_sibling			ScoreboardCompactOpponentBackground31
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentMic31
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerMic
		pin_to_sibling			ScoreboardCompactOpponentBackground31
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					0
		ypos					0
		wide					11
		tall					10
	}
	ScoreboardCompactOpponentStatus31
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					10
		tall					10
	}
	ScoreboardCompactOpponentArt31
	{
		ControlName				ImagePanel
		InheritProperties		ScoreboardPlayerStatus
		xpos					0
		ypos					0
		wide					20
		tall					10
		fillcolor				"0 0 0 255"
	}
	ScoreboardCompactOpponentLvl31
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerLevel
		pin_to_sibling			ScoreboardCompactOpponentBackground31
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-43
		ypos					0
		wide					14
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentName31
	{
		ControlName				Label
		InheritProperties 		ScoreboardPlayerName
		pin_to_sibling			ScoreboardCompactOpponentBackground31
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		xpos					-58
		ypos					0
		tall					10
		font					ScoreboardColumnHeaderFont
		textinsetx				4
	}
	ScoreboardCompactOpponentPartyLeader31
	{
		ControlName				ImagePanel
		InheritProperties 		ScoreboardPlayerPartyLeader
		pin_to_sibling			ScoreboardCompactOpponentName31
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					10
	}
	ScoreboardCompactOpponentConnection31
	{
		ControlName				ImagePanel	[$GAMECONSOLE]
		ControlName				Label 		[!$GAMECONSOLE]
		InheritProperties 		ScoreboardColumnConnection
		pin_to_sibling			ScoreboardCompactOpponentBackground31
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					22
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentPing31
	{
		ControlName				Label
		InheritProperties 		ScoreboardPing
		pin_to_sibling			ScoreboardCompactOpponentBackground31
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn6_31
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground31
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-23
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn5_31
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground31
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-47
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn4_31
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground31
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-71
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn3_31
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground31
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-95
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn2_31
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground31
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-119
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn1_31
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground31
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-143
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}
	ScoreboardCompactOpponentColumn0_31
	{
		ControlName				Label
		InheritProperties 		ScoreboardColumnData
		pin_to_sibling			ScoreboardCompactOpponentBackground31
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		xpos					-167
		ypos					0
		wide					24
		tall					10
		font					ScoreboardColumnHeaderFont
	}

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

	ScoreboardBadRepPresentMessage
	{
		ControlName				Label
		pin_to_sibling 			ScoreboardBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
		ypos 					2
		auto_wide_tocontents	1
		auto_tall_tocontents	1
		visible 				0
		font 					FooterFont
		labelText				""
		fgcolor_override 		"255 50 50 255"
	}

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

	// In reverse order because these fill from right to left
	ScoreboardGamepadFooterButton0
	{
		ControlName				Label
		InheritProperties		ScoreboardGamepadFooterButton
		pin_to_sibling 			ScoreboardBackground
		pin_corner_to_sibling	1
		pin_to_sibling_corner	3
		ypos 					2
		labelText				"#X_BUTTON_MUTE"
		// labelText				"#Y_BUTTON_PLAYER_PROFILE" [!$GAMECONSOLE]
		// labelText				"#Y_BUTTON_GAMERCARD" [$GAMECONSOLE]
	}
	ScoreboardGamepadFooterButton1
	{
		ControlName				Label
		InheritProperties		ScoreboardGamepadFooterButton
		pin_to_sibling			ScoreboardGamepadFooterButton0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		xpos 					10
		labelText				"#X_BUTTON_MUTE"
		visible					0
		enabled					0
	}

	ScoreboardKeyboardFooterButton0
	{
		ControlName				Label
		classname				ScoreboardKeyboardFooterButtonClass
		zpos					3
		auto_wide_tocontents 	1
		tall 					16
		font					FooterFont
		allcaps					1
		fgcolor_override 		"255 255 255 255" // HudBase160 is bad, and is defaulting everything to have 160 alpha
		enabled					1
		visible					1

		pin_to_sibling 			ScoreboardBackground
		pin_corner_to_sibling	1
		pin_to_sibling_corner	3
		ypos 					2
		labelText				"#SCOREBOARD_KB_MUTE"

		activeInputExclusivePaint	keyboard
	}
	ScoreboardKeyboardFooterButton1
	{
		ControlName				Label
		classname				ScoreboardKeyboardFooterButtonClass
		zpos					3
		auto_wide_tocontents 	1
		tall 					16
		font					FooterFont
		allcaps					1
		fgcolor_override 		"255 255 255 255" // HudBase160 is bad, and is defaulting everything to have 160 alpha
		enabled					1
		visible					1

		pin_to_sibling			ScoreboardKeyboardFooterButton0
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		xpos 					10
		labelText				"#SCOREBOARD_KB_SCROLL_DOWN"

		activeInputExclusivePaint	keyboard
	}
	ScoreboardKeyboardFooterButton2
	{
		ControlName				Label
		classname				ScoreboardKeyboardFooterButtonClass
		zpos					3
		auto_wide_tocontents 	1
		tall 					16
		font					FooterFont
		allcaps					1
		fgcolor_override 		"255 255 255 255" // HudBase160 is bad, and is defaulting everything to have 160 alpha
		enabled					1
		visible					1

		pin_to_sibling			ScoreboardKeyboardFooterButton1
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		xpos 					10
		labelText				"#SCOREBOARD_KB_SCROLL_UP"

		activeInputExclusivePaint	keyboard
	}

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// COOP WAVE INFO

	ScoreboardTD_WaveNumber
	{
		ControlName				Label
		xpos 					-6
		ypos					7
		zpos					1012
		visible					0
		auto_wide_tocontents	1
		auto_tall_tocontents	1
		font					ScoreboardFont
		labelText				"WAVE NUMBER"
		allcaps					1
		fgcolor_override	 	"204 234 255 255"
		bgcolor_override 		"255 127 127 127"

		pin_to_sibling			ScoreboardTeammateBackground3
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
	}

	ScoreboardTD_WaveName
	{
		ControlName				Label
		xpos 					4
		ypos					0
		zpos					1012
		visible					0
		auto_wide_tocontents	1
		auto_tall_tocontents	1
		font					ScoreboardFont
		labelText				"WAVE NAME"
		allcaps					1
		fgcolor_override	 	"204 234 255 255"

		pin_to_sibling			ScoreboardTD_WaveNumber
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}

	ScoreboardTD_RemainingEnemies
	{
		ControlName				Label
		ypos					4
		zpos					1012
		visible					0
		auto_wide_tocontents	1
		auto_tall_tocontents	1
		font					HudFontSmallPlain
		labelText				"#COOP_REMAINING_ENEMIES"
		allcaps					1
		fgcolor_override	 	"255 255 255 255"

		pin_to_sibling			ScoreboardTD_WaveNumber
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
	}

	ScoreboardTD_ContinuesRemaining_Title
	{
		ControlName				Label
		ypos					45
		zpos					1012
		visible					0
		wide					60
		tall					36
		font					HudFontSmallPlain
		labelText				"#SCOREBOARD_TD_CONTINUES"
		allcaps					1
		centerwrap				1
		textAlignment			"center"
//		textinsety				-1
		fgcolor_override	 	"204 234 255 255"

		pin_to_sibling			ScoreboardMyTeamLogo
		pin_corner_to_sibling	4
		pin_to_sibling_corner	6
	}

	ScoreboardTD_ContinuesRemaining_Count
	{
		ControlName				Label
		ypos					-2
		zpos					1012
		visible					0
		wide					101
		tall					30
		font					HudNumbersMedium
		labelText				"3"
		textAlignment			"center"
		fgcolor_override	 	"255 255 255 255"

		pin_to_sibling			ScoreboardTD_ContinuesRemaining_Title
		pin_corner_to_sibling	4
		pin_to_sibling_corner	6
	}

	ScoreboardTD_WaveEnemyType_0
	{
		ControlName					CNestedPanel
		InheritProperties 			ScoreboardTD_WaveEnemy

		ypos						5
		xpos						0

		pin_to_sibling				ScoreboardTD_RemainingEnemies
		pin_corner_to_sibling		0
		pin_to_sibling_corner		2
	}

	ScoreboardTD_WaveEnemyType_1
	{
		ControlName					CNestedPanel
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_0
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveEnemyType_2
	{
		ControlName					CNestedPanel
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_1
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveEnemyType_3
	{
		ControlName					CNestedPanel
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_2
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveEnemyType_4
	{
		ControlName					CNestedPanel
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_3
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveEnemyType_5
	{
		ControlName					CNestedPanel
		InheritProperties 			ScoreboardTD_WaveEnemy

		ypos						5
		xpos						0

		pin_to_sibling				ScoreboardTD_WaveEnemyType_0
		pin_corner_to_sibling		0
		pin_to_sibling_corner		2
	}

	ScoreboardTD_WaveEnemyType_6
	{
		ControlName					CNestedPanel
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_5
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveEnemyType_7
	{
		ControlName					CNestedPanel
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_6
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveEnemyType_8
	{
		ControlName					CNestedPanel
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_7
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveEnemyType_9
	{
		ControlName					CNestedPanel
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_8
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// COOP WAVE INFO for boards with more than 4 rows (Frontier Defense with 5 to 9 listed players)
// The block above is pinned under row 3 (the 4th row): right for the 4 rows of vanilla Frontier Defense, on top of the player rows with more.
// The sets below are copies of it ("_R<n>"): the same elements and offsets, but WaveNumber is pinned under row n instead, so the block sits as
// far under the last row as the original sits under row 3. cl_scoreboard.nut (InitCoopScoreboard) uses the set of row (rows - 1), hides the others.

	ScoreboardTD_WaveNumber_R4
	{
		ControlName				Label
		xpos 					-6
		ypos					7
		zpos					1012
		visible					0
		auto_wide_tocontents	1
		auto_tall_tocontents	1
		font					ScoreboardFont
		labelText				"WAVE NUMBER"
		allcaps					1
		fgcolor_override	 	"204 234 255 255"
		bgcolor_override 		"255 127 127 127"

		pin_to_sibling			ScoreboardTeammateBackground4
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
	}

	ScoreboardTD_WaveName_R4
	{
		ControlName				Label
		xpos 					4
		ypos					0
		zpos					1012
		visible					0
		auto_wide_tocontents	1
		auto_tall_tocontents	1
		font					ScoreboardFont
		labelText				"WAVE NAME"
		allcaps					1
		fgcolor_override	 	"204 234 255 255"

		pin_to_sibling			ScoreboardTD_WaveNumber_R4
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}

	ScoreboardTD_RemainingEnemies_R4
	{
		ControlName				Label
		ypos					4
		zpos					1012
		visible					0
		auto_wide_tocontents	1
		auto_tall_tocontents	1
		font					HudFontSmallPlain
		labelText				"#COOP_REMAINING_ENEMIES"
		allcaps					1
		fgcolor_override	 	"255 255 255 255"

		pin_to_sibling			ScoreboardTD_WaveNumber_R4
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
	}

	ScoreboardTD_WaveEnemyType_0_R4
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		ypos						5
		xpos						0

		pin_to_sibling				ScoreboardTD_RemainingEnemies_R4
		pin_corner_to_sibling		0
		pin_to_sibling_corner		2
	}

	ScoreboardTD_WaveEnemyType_1_R4
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_0_R4
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveEnemyType_2_R4
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_1_R4
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveEnemyType_3_R4
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_2_R4
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveEnemyType_4_R4
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_3_R4
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveEnemyType_5_R4
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		ypos						5
		xpos						0

		pin_to_sibling				ScoreboardTD_WaveEnemyType_0_R4
		pin_corner_to_sibling		0
		pin_to_sibling_corner		2
	}

	ScoreboardTD_WaveEnemyType_6_R4
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_5_R4
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveEnemyType_7_R4
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_6_R4
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveEnemyType_8_R4
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_7_R4
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveEnemyType_9_R4
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_8_R4
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveNumber_R5
	{
		ControlName				Label
		xpos 					-6
		ypos					7
		zpos					1012
		visible					0
		auto_wide_tocontents	1
		auto_tall_tocontents	1
		font					ScoreboardFont
		labelText				"WAVE NUMBER"
		allcaps					1
		fgcolor_override	 	"204 234 255 255"
		bgcolor_override 		"255 127 127 127"

		pin_to_sibling			ScoreboardTeammateBackground5
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
	}

	ScoreboardTD_WaveName_R5
	{
		ControlName				Label
		xpos 					4
		ypos					0
		zpos					1012
		visible					0
		auto_wide_tocontents	1
		auto_tall_tocontents	1
		font					ScoreboardFont
		labelText				"WAVE NAME"
		allcaps					1
		fgcolor_override	 	"204 234 255 255"

		pin_to_sibling			ScoreboardTD_WaveNumber_R5
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}

	ScoreboardTD_RemainingEnemies_R5
	{
		ControlName				Label
		ypos					4
		zpos					1012
		visible					0
		auto_wide_tocontents	1
		auto_tall_tocontents	1
		font					HudFontSmallPlain
		labelText				"#COOP_REMAINING_ENEMIES"
		allcaps					1
		fgcolor_override	 	"255 255 255 255"

		pin_to_sibling			ScoreboardTD_WaveNumber_R5
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
	}

	ScoreboardTD_WaveEnemyType_0_R5
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		ypos						5
		xpos						0

		pin_to_sibling				ScoreboardTD_RemainingEnemies_R5
		pin_corner_to_sibling		0
		pin_to_sibling_corner		2
	}

	ScoreboardTD_WaveEnemyType_1_R5
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_0_R5
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveEnemyType_2_R5
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_1_R5
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveEnemyType_3_R5
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_2_R5
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveEnemyType_4_R5
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_3_R5
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveEnemyType_5_R5
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		ypos						5
		xpos						0

		pin_to_sibling				ScoreboardTD_WaveEnemyType_0_R5
		pin_corner_to_sibling		0
		pin_to_sibling_corner		2
	}

	ScoreboardTD_WaveEnemyType_6_R5
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_5_R5
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveEnemyType_7_R5
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_6_R5
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveEnemyType_8_R5
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_7_R5
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveEnemyType_9_R5
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_8_R5
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveNumber_R6
	{
		ControlName				Label
		xpos 					-6
		ypos					7
		zpos					1012
		visible					0
		auto_wide_tocontents	1
		auto_tall_tocontents	1
		font					ScoreboardFont
		labelText				"WAVE NUMBER"
		allcaps					1
		fgcolor_override	 	"204 234 255 255"
		bgcolor_override 		"255 127 127 127"

		pin_to_sibling			ScoreboardTeammateBackground6
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
	}

	ScoreboardTD_WaveName_R6
	{
		ControlName				Label
		xpos 					4
		ypos					0
		zpos					1012
		visible					0
		auto_wide_tocontents	1
		auto_tall_tocontents	1
		font					ScoreboardFont
		labelText				"WAVE NAME"
		allcaps					1
		fgcolor_override	 	"204 234 255 255"

		pin_to_sibling			ScoreboardTD_WaveNumber_R6
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}

	ScoreboardTD_RemainingEnemies_R6
	{
		ControlName				Label
		ypos					4
		zpos					1012
		visible					0
		auto_wide_tocontents	1
		auto_tall_tocontents	1
		font					HudFontSmallPlain
		labelText				"#COOP_REMAINING_ENEMIES"
		allcaps					1
		fgcolor_override	 	"255 255 255 255"

		pin_to_sibling			ScoreboardTD_WaveNumber_R6
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
	}

	ScoreboardTD_WaveEnemyType_0_R6
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		ypos						5
		xpos						0

		pin_to_sibling				ScoreboardTD_RemainingEnemies_R6
		pin_corner_to_sibling		0
		pin_to_sibling_corner		2
	}

	ScoreboardTD_WaveEnemyType_1_R6
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_0_R6
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveEnemyType_2_R6
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_1_R6
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveEnemyType_3_R6
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_2_R6
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveEnemyType_4_R6
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_3_R6
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveEnemyType_5_R6
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		ypos						5
		xpos						0

		pin_to_sibling				ScoreboardTD_WaveEnemyType_0_R6
		pin_corner_to_sibling		0
		pin_to_sibling_corner		2
	}

	ScoreboardTD_WaveEnemyType_6_R6
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_5_R6
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveEnemyType_7_R6
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_6_R6
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveEnemyType_8_R6
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_7_R6
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveEnemyType_9_R6
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_8_R6
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveNumber_R7
	{
		ControlName				Label
		xpos 					-6
		ypos					7
		zpos					1012
		visible					0
		auto_wide_tocontents	1
		auto_tall_tocontents	1
		font					ScoreboardFont
		labelText				"WAVE NUMBER"
		allcaps					1
		fgcolor_override	 	"204 234 255 255"
		bgcolor_override 		"255 127 127 127"

		pin_to_sibling			ScoreboardTeammateBackground7
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
	}

	ScoreboardTD_WaveName_R7
	{
		ControlName				Label
		xpos 					4
		ypos					0
		zpos					1012
		visible					0
		auto_wide_tocontents	1
		auto_tall_tocontents	1
		font					ScoreboardFont
		labelText				"WAVE NAME"
		allcaps					1
		fgcolor_override	 	"204 234 255 255"

		pin_to_sibling			ScoreboardTD_WaveNumber_R7
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}

	ScoreboardTD_RemainingEnemies_R7
	{
		ControlName				Label
		ypos					4
		zpos					1012
		visible					0
		auto_wide_tocontents	1
		auto_tall_tocontents	1
		font					HudFontSmallPlain
		labelText				"#COOP_REMAINING_ENEMIES"
		allcaps					1
		fgcolor_override	 	"255 255 255 255"

		pin_to_sibling			ScoreboardTD_WaveNumber_R7
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
	}

	ScoreboardTD_WaveEnemyType_0_R7
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		ypos						5
		xpos						0

		pin_to_sibling				ScoreboardTD_RemainingEnemies_R7
		pin_corner_to_sibling		0
		pin_to_sibling_corner		2
	}

	ScoreboardTD_WaveEnemyType_1_R7
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_0_R7
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveEnemyType_2_R7
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_1_R7
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveEnemyType_3_R7
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_2_R7
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveEnemyType_4_R7
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_3_R7
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveEnemyType_5_R7
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		ypos						5
		xpos						0

		pin_to_sibling				ScoreboardTD_WaveEnemyType_0_R7
		pin_corner_to_sibling		0
		pin_to_sibling_corner		2
	}

	ScoreboardTD_WaveEnemyType_6_R7
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_5_R7
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveEnemyType_7_R7
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_6_R7
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveEnemyType_8_R7
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_7_R7
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveEnemyType_9_R7
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_8_R7
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveNumber_R8
	{
		ControlName				Label
		xpos 					-6
		ypos					7
		zpos					1012
		visible					0
		auto_wide_tocontents	1
		auto_tall_tocontents	1
		font					ScoreboardFont
		labelText				"WAVE NUMBER"
		allcaps					1
		fgcolor_override	 	"204 234 255 255"
		bgcolor_override 		"255 127 127 127"

		pin_to_sibling			ScoreboardTeammateBackground8
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
	}

	ScoreboardTD_WaveName_R8
	{
		ControlName				Label
		xpos 					4
		ypos					0
		zpos					1012
		visible					0
		auto_wide_tocontents	1
		auto_tall_tocontents	1
		font					ScoreboardFont
		labelText				"WAVE NAME"
		allcaps					1
		fgcolor_override	 	"204 234 255 255"

		pin_to_sibling			ScoreboardTD_WaveNumber_R8
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}

	ScoreboardTD_RemainingEnemies_R8
	{
		ControlName				Label
		ypos					4
		zpos					1012
		visible					0
		auto_wide_tocontents	1
		auto_tall_tocontents	1
		font					HudFontSmallPlain
		labelText				"#COOP_REMAINING_ENEMIES"
		allcaps					1
		fgcolor_override	 	"255 255 255 255"

		pin_to_sibling			ScoreboardTD_WaveNumber_R8
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
	}

	ScoreboardTD_WaveEnemyType_0_R8
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		ypos						5
		xpos						0

		pin_to_sibling				ScoreboardTD_RemainingEnemies_R8
		pin_corner_to_sibling		0
		pin_to_sibling_corner		2
	}

	ScoreboardTD_WaveEnemyType_1_R8
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_0_R8
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveEnemyType_2_R8
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_1_R8
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveEnemyType_3_R8
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_2_R8
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveEnemyType_4_R8
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_3_R8
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveEnemyType_5_R8
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		ypos						5
		xpos						0

		pin_to_sibling				ScoreboardTD_WaveEnemyType_0_R8
		pin_corner_to_sibling		0
		pin_to_sibling_corner		2
	}

	ScoreboardTD_WaveEnemyType_6_R8
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_5_R8
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveEnemyType_7_R8
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_6_R8
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveEnemyType_8_R8
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_7_R8
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

	ScoreboardTD_WaveEnemyType_9_R8
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy

		xpos						6

		pin_to_sibling				ScoreboardTD_WaveEnemyType_8_R8
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1
	}

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// COOP, compact board (Frontier Defense with more than 9 listed players: one column of compact rows). cl_scoreboard.nut (InitCoopCompactLayout,
// UpdateCoopCompactLayout) sizes these. The co-op background texture is painted for the 4 row board, so this board draws its blocks as the
// texture does: a translucent frame (ScoreboardBackground, drawn with hud/white) with an opaque border, an opaque panel behind the player rows,
// and right of it, after a 2 unit gap, the wave panel: wave number and name over a grey line (the title strip, 18 units), then the remaining
// enemies and the enemy cards (cards 1 - 9 pinned to card 0 and placed in a grid by script).

	ScoreboardCoopBorderTop_C
	{
		ControlName				ImagePanel
		wide					700
		tall					2
		zpos					1009
		visible					0
		fillcolor				"0 0 0 255"
		
		pin_to_sibling			ScoreboardBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}

	ScoreboardCoopBorderBottom_C
	{
		ControlName				ImagePanel
		wide					700
		tall					2
		zpos					1009
		visible					0
		fillcolor				"0 0 0 255"
		
		pin_to_sibling			ScoreboardBackground
		pin_corner_to_sibling	2
		pin_to_sibling_corner	2
	}

	ScoreboardCoopBorderLeft_C
	{
		ControlName				ImagePanel
		wide					2
		tall					338
		zpos					1009
		visible					0
		fillcolor				"0 0 0 255"
		
		pin_to_sibling			ScoreboardBackground
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}

	ScoreboardCoopBorderRight_C
	{
		ControlName				ImagePanel
		wide					2
		tall					338
		zpos					1009
		visible					0
		fillcolor				"0 0 0 255"
		
		pin_to_sibling			ScoreboardBackground
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
	}

	ScoreboardCoopPlayersPanel_C
	{
		ControlName				ImagePanel
		xpos					11
		ypos					12
		wide					311
		tall					200
		zpos					1009
		visible					0
		fillcolor				"0 0 0 255"
		
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}

	ScoreboardCoopWavePanel_C
	{
		ControlName				ImagePanel
		xpos					2
		ypos					12
		wide					360
		tall					200
		zpos					1009
		visible					0
		fillcolor				"0 0 0 255"
		
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}

	ScoreboardCoopWaveLine_C
	{
		ControlName				ImagePanel
		ypos					-18
		wide					360
		tall					1
		zpos					1010
		visible					0
		fillcolor				"41 48 49 255"
		
		pin_to_sibling			ScoreboardCoopWavePanel_C
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
	}

	ScoreboardTD_WaveNumber_C
	{
		ControlName				Label
		xpos 					8
		ypos					7
		zpos					1012
		visible					0
		auto_wide_tocontents	1
		auto_tall_tocontents	1
		font					ScoreboardFont
		labelText				"WAVE NUMBER"
		allcaps					1
		fgcolor_override	 	"204 234 255 255"
		
		pin_to_sibling			ScoreboardCompactTeammateBackground0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}

	ScoreboardTD_WaveName_C
	{
		ControlName				Label
		xpos 					4
		ypos					0
		zpos					1012
		visible					0
		auto_wide_tocontents	1
		auto_tall_tocontents	1
		font					ScoreboardFont
		labelText				"WAVE NAME"
		allcaps					1
		fgcolor_override	 	"204 234 255 255"
		
		pin_to_sibling			ScoreboardTD_WaveNumber_C
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
	}

	ScoreboardTD_RemainingEnemies_C
	{
		ControlName				Label
		ypos					4
		zpos					1012
		visible					0
		auto_wide_tocontents	1
		auto_tall_tocontents	1
		font					HudFontSmallPlain
		labelText				"#COOP_REMAINING_ENEMIES"
		allcaps					1
		fgcolor_override	 	"255 255 255 255"
		
		pin_to_sibling			ScoreboardTD_WaveNumber_C
		pin_corner_to_sibling	0
		pin_to_sibling_corner	2
	}

	ScoreboardTD_WaveEnemyType_0_C
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy
		
		ypos						5
		xpos						0
		
		pin_to_sibling				ScoreboardTD_RemainingEnemies_C
		pin_corner_to_sibling		0
		pin_to_sibling_corner		2
	}

	ScoreboardTD_WaveEnemyType_1_C
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy
		
		pin_to_sibling				ScoreboardTD_WaveEnemyType_0_C
		pin_corner_to_sibling		0
		pin_to_sibling_corner		0
	}

	ScoreboardTD_WaveEnemyType_2_C
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy
		
		pin_to_sibling				ScoreboardTD_WaveEnemyType_0_C
		pin_corner_to_sibling		0
		pin_to_sibling_corner		0
	}

	ScoreboardTD_WaveEnemyType_3_C
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy
		
		pin_to_sibling				ScoreboardTD_WaveEnemyType_0_C
		pin_corner_to_sibling		0
		pin_to_sibling_corner		0
	}

	ScoreboardTD_WaveEnemyType_4_C
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy
		
		pin_to_sibling				ScoreboardTD_WaveEnemyType_0_C
		pin_corner_to_sibling		0
		pin_to_sibling_corner		0
	}

	ScoreboardTD_WaveEnemyType_5_C
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy
		
		pin_to_sibling				ScoreboardTD_WaveEnemyType_0_C
		pin_corner_to_sibling		0
		pin_to_sibling_corner		0
	}

	ScoreboardTD_WaveEnemyType_6_C
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy
		
		pin_to_sibling				ScoreboardTD_WaveEnemyType_0_C
		pin_corner_to_sibling		0
		pin_to_sibling_corner		0
	}

	ScoreboardTD_WaveEnemyType_7_C
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy
		
		pin_to_sibling				ScoreboardTD_WaveEnemyType_0_C
		pin_corner_to_sibling		0
		pin_to_sibling_corner		0
	}

	ScoreboardTD_WaveEnemyType_8_C
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy
		
		pin_to_sibling				ScoreboardTD_WaveEnemyType_0_C
		pin_corner_to_sibling		0
		pin_to_sibling_corner		0
	}

	ScoreboardTD_WaveEnemyType_9_C
	{
		ControlName					CNestedPanel
		visible						0
		InheritProperties 			ScoreboardTD_WaveEnemy
		
		pin_to_sibling				ScoreboardTD_WaveEnemyType_0_C
		pin_corner_to_sibling		0
		pin_to_sibling_corner		0
	}

	ScoreboardTD_Star_0
	{
		ControlName			ImagePanel
		xpos				12
		ypos				15
		wide				28
		tall				28
		visible				0
		image				"../ui/menu/lobby/map_star_empty_small"
		scaleImage			1

		pin_to_sibling				ScoreboardTD_ContinuesRemaining_Title
		pin_corner_to_sibling		2
		pin_to_sibling_corner		0

		zpos			1101
	}

	ScoreboardTD_Star_1
	{
		ControlName			ImagePanel
		ypos				0
		wide				28
		tall				28
		visible				0
		image				"../ui/menu/lobby/map_star_empty_small"
		scaleImage			1

		pin_to_sibling				ScoreboardTD_Star_0
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1

		zpos			1101
	}

	ScoreboardTD_Star_2
	{
		ControlName			ImagePanel
		ypos				0
		wide				28
		tall				28
		visible				0
		image				"../ui/menu/lobby/map_star_empty_small"
		scaleImage			1

		pin_to_sibling				ScoreboardTD_Star_1
		pin_corner_to_sibling		0
		pin_to_sibling_corner		1

		zpos			1101
	}
}
