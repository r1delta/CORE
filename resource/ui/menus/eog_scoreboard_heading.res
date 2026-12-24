"Resource/UI/menus/eog_scoreboard_heading.res"
{
	Background
	{
		ControlName				ImagePanel
		xpos					0
		ypos					0
		wide					553
		tall					15
		visible					1
		scaleImage				1
		image					"HUD/white"
		drawColor				"0 0 0 150"
	}
	Logo
	{
		ControlName				ImagePanel
		xpos					11
		ypos					0
		zpos					1
		wide					15
		tall					15
		visible					1
		scaleImage				1
	}
	TeamName
	{
		ControlName				Label
		xpos					56
		ypos					0
		zpos					1
		wide					250
		tall					15
		visible					1
		font					EOGScoreboardFont
		textAlignment			west
		labelText				""
		fgcolor_override		"204 234 255 255"
		allcaps					1
		textinsetx				8
	}
	Score
	{
		ControlName				Label
		xpos					30
		ypos					0
		zpos					1
		wide					26
		tall					15
		visible					1
		font					EOGScoreboardFont
		textAlignment			center
		labelText				""
		fgcolor_override		"230 230 230 255"
	}
}
