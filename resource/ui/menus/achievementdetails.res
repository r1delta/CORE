// The details of an achievement in the challenge menu, laid over the challenge details (challengedetails.res): the
// achievement's art, and under it its name, description, progress and reward. The background is the challenge details'
// with its right hand column laid out again; the positions here follow that picture.
"Resource/UI/menus/achievementdetails.res"
{
	Background
	{
		ControlName				ImagePanel
		xpos					0
		ypos					0
		zpos					3
		wide					760
		tall					340
		visible					1
		scaleImage				1
		image 					"../ui/menu/challenges/achievement_menu_back"
	}

	Art
	{
		ControlName				ImagePanel
		xpos					407
		ypos					13
		zpos					100
		wide					318
		tall					179
		visible					1
		scaleImage				1
		image 					"../ui/menu/achievement_art/game_update_8"
	}

	Name
	{
		ControlName				Label
		xpos					372
		ypos					195
		zpos					100
		wide					388
		tall					24
		visible					1
		font					ChallengeNameFont
		labelText				"[ACHIEVEMENT NAME]"
		textAlignment			center
		allcaps					1
		fgcolor_override		"255 255 255 255"
	}

	Description
	{
		ControlName				Label
		xpos					407
		ypos					219
		zpos					100
		wide					318
		tall					34
		visible					1
		font					ChallengeDescriptionFont
		labelText				"[ACHIEVEMENT DESCRIPTION]"
		textAlignment			center
		centerwrap				1
		allcaps					0
		fgcolor_override		"230 161 23 255"
		bgcolor_override		"0 0 0 200"
		paintbackground 		1
	}

	ProgressHeader
	{
		ControlName				Label
		xpos					407
		ypos					257
		zpos					100
		wide					157
		tall					19
		visible					1
		font					ChallengeProgressHeaderFont
		labelText				"#CHALLENGE_PROGRESS_HEADER"
		textAlignment			east
		allcaps					1
		fgcolor_override		"50 50 50 255"
	}

	Progress
	{
		ControlName				Label
		xpos					568
		ypos					257
		zpos					100
		wide					157
		tall					19
		visible					1
		font					ChallengeProgressFont
		labelText				"[ACHIEVEMENT PROGRESS]"
		textAlignment			west
		allcaps					1
		fgcolor_override		"50 50 50 255"
	}

	RewardHeader
	{
		ControlName				Label
		xpos					405
		ypos					280
		zpos					100
		wide					322
		tall					18
		visible					1
		font					ChallengeNameFont
		labelText				"#CHALLENGE_REWARD_HEADER"
		textAlignment			center
		allcaps					1
		fgcolor_override		"255 255 255 255"
	}

	// The reward in one row: the coin, the amount (as wide as its text) and the lobby background after it
	CoinIcon
	{
		ControlName				ImagePanel
		xpos					458
		ypos					303
		zpos					100
		wide					24
		tall					24
		visible					1
		image					"../vgui/black_market/coin"
		scaleImage				1
		drawColor				"204 234 255 255"
	}

	CoinAmount
	{
		ControlName				Label
		zpos					100
		auto_wide_tocontents	1
		tall 					22
		visible					1
		font					ChallengeCoinRewardFont
		labelText				"XXXXX"
		textAlignment			west
		fgcolor_override		"50 50 50 255"

		pin_to_sibling			CoinIcon
		pin_corner_to_sibling	7
		pin_to_sibling_corner	5
	}

	LobbyBackground
	{
		ControlName				Label
		zpos					100
		wide					170
		tall 					22
		visible					1
		font					ChallengeCoinRewardFontSmall
		labelText				"#ACHIEVEMENT_REWARD_LOBBY_BACKGROUND"
		textAlignment			west
		textinsetx				6
		allcaps					1
		fgcolor_override		"50 50 50 255"

		pin_to_sibling			CoinAmount
		pin_corner_to_sibling	7
		pin_to_sibling_corner	5
	}
}
