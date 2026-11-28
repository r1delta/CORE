"Resource/UI/menus/eog_scoreboard_bar_compact.res"
{
	Background
	{
		ControlName				ImagePanel
		xpos 					0
		ypos					0
		visible					1
		scaleImage				1
		image 					"../ui/menu/scoreboard/friendly_slot"
		wide					285
		tall					9
	}
	GenIcon
	{
		ControlName				ImagePanel

		xpos					1
		zpos					1013
		visible					1
		scaleImage				1
		fillcolor				"0 0 0 255"

		pin_to_sibling			Background
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		wide					18
		tall					9
	}
	PlayerLevel
	{
		ControlName				Label

		zpos					1012
		visible					1
		textAlignment			center
		labelText				"L"
		fgcolor_override 		"230 230 230 255"
		bgcolor_override 		"0 0 0 255"
		paintbackground			1

		pin_to_sibling			GenIcon
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		wide					12
		tall					9
		font					CopyrightFont
	}
	PlayerName
	{
		ControlName				Label
		xpos					1
		zpos					1012
		visible					0
		textAlignment			west
		fgcolor_override 		"230 230 230 255"
		labelText				"[PLAYER NAME]"

		pin_to_sibling			PlayerLevel
		pin_corner_to_sibling	0
		pin_to_sibling_corner	1
		wide					122
		tall					9
		font					CopyrightFont
		textinsetx				4
	}
	ColumnValue6
	{
		ControlName				Label
		InheritProperties 		EOGScoreboardColumnData
		pin_to_sibling			Background
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
		wide					26
		tall					9
		font					CopyrightFont
	}
	ColumnValueLine6
	{
		ControlName				Label
		InheritProperties 		EOGScoreboardColumnLine
		pin_to_sibling			ColumnValue6
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					9
	}
	ColumnValue5
	{
		ControlName				Label
		InheritProperties 		EOGScoreboardColumnData
		pin_to_sibling			ColumnValue6
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		wide					26
		tall					9
		font					CopyrightFont
	}
	ColumnValueLine5
	{
		ControlName				Label
		InheritProperties 		EOGScoreboardColumnLine
		pin_to_sibling			ColumnValue5
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					9
	}
	ColumnValue4
	{
		ControlName				Label
		InheritProperties 		EOGScoreboardColumnData
		pin_to_sibling			ColumnValue5
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		wide					26
		tall					9
		font					CopyrightFont
	}
	ColumnValueLine4
	{
		ControlName				Label
		InheritProperties 		EOGScoreboardColumnLine
		pin_to_sibling			ColumnValue4
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					9
	}
	ColumnValue3
	{
		ControlName				Label
		InheritProperties 		EOGScoreboardColumnData
		pin_to_sibling			ColumnValue4
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		wide					26
		tall					9
		font					CopyrightFont
	}
	ColumnValueLine3
	{
		ControlName				Label
		InheritProperties 		EOGScoreboardColumnLine
		pin_to_sibling			ColumnValue3
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					9
	}
	ColumnValue2
	{
		ControlName				Label
		InheritProperties 		EOGScoreboardColumnData
		pin_to_sibling			ColumnValue3
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		wide					26
		tall					9
		font					CopyrightFont
	}
	ColumnValueLine2
	{
		ControlName				Label
		InheritProperties 		EOGScoreboardColumnLine
		pin_to_sibling			ColumnValue2
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					9
	}
	ColumnValue1
	{
		ControlName				Label
		InheritProperties 		EOGScoreboardColumnData
		pin_to_sibling			ColumnValue2
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		wide					26
		tall					9
		font					CopyrightFont
	}
	ColumnValueLine1
	{
		ControlName				Label
		InheritProperties 		EOGScoreboardColumnLine
		pin_to_sibling			ColumnValue1
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					9
	}
	ColumnValue0
	{
		ControlName				Label
		InheritProperties 		EOGScoreboardColumnData
		pin_to_sibling			ColumnValue1
		pin_corner_to_sibling	1
		pin_to_sibling_corner	0
		wide					26
		tall					9
		font					CopyrightFont
	}
	ColumnValueLine0
	{
		ControlName				Label
		InheritProperties 		EOGScoreboardColumnLine
		pin_to_sibling			ColumnValue0
		pin_corner_to_sibling	0
		pin_to_sibling_corner	0
		tall					9
	}


}