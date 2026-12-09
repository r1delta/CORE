"Resource/UI/menus/challengebuttonspage.res"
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
		image 					"../ui/menu/challenges/challenge_menu_back"
	}

	ChallengeRewardPanel
	{
		ControlName				CNestedPanel
		InheritProperties 		ChallengeRewardsPanel
		xpos					400
		ypos					196
	}

	ChallengeIcon
	{
		ControlName				ImagePanel
		classname				"ChallengeIcon"
		xpos					-164
		ypos					-20
		zpos					100
		wide					60
		tall					71
		visible					1
		scaleImage				1
		image 					"../ui/menu/challenge_icons/first_strike"

		pin_to_sibling			Background
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
	}

	ChallengeName
	{
		ControlName				Label
		classname				"ChallengeName"
		xpos					0
		ypos					-100
		zpos					100
		wide					388
		tall					24
		visible					1
		font					ChallengeNameFont
		labelText				"[CHALLENGE NAME]"
		textAlignment			center
		allcaps					1
		fgcolor_override		"255 255 255 255"

		pin_to_sibling			Background
		pin_corner_to_sibling	1
		pin_to_sibling_corner	1
	}

	ChallengeDescription
	{
		ControlName				Label
		classname				"ChallengeDescription"
		xpos					0
		ypos					0
		zpos					100
		wide					318
		tall					34
		visible					1
		font					ChallengeDescriptionFont
		labelText				"[CHALLENGE DESCRIPTION]"
		textAlignment			center
		centerwrap				1
		allcaps					0
		fgcolor_override		"230 161 23 255"//"50 50 50 255"
		bgcolor_override		"0 0 0 200"
		paintbackground 		1

		pin_to_sibling			ChallengeName
		pin_corner_to_sibling	4
		pin_to_sibling_corner	6
	}

	ChallengeProgressHeader
	{
		ControlName				Label
		classname 				"ChallengeProgressHeader"
		xpos					-2
		ypos					5
		zpos					100
		wide					157
		tall					30
		visible					1
		font					ChallengeProgressHeaderFont
		labelText				"#CHALLENGE_PROGRESS_HEADER"
		textAlignment			north-east
		allcaps					1
		fgcolor_override		"50 50 50 255"

		pin_to_sibling			ChallengeDescription
		pin_corner_to_sibling	1
		pin_to_sibling_corner	6
	}

	ChallengeProgress
	{
		ControlName				Label
		classname				"ChallengeProgress"
		xpos					2
		ypos					5
		zpos					100
		wide					157
		tall					30
		visible					1
		font					ChallengeProgressFont
		labelText				"[CHALLENGE PROGRESS]"
		textAlignment			north-west
		wrap					1
		allcaps					1
		fgcolor_override		"50 50 50 255"

		pin_to_sibling			ChallengeDescription
		pin_corner_to_sibling	0
		pin_to_sibling_corner	6
	}

	// An achievement's details, shown in place of the above (ui/menu_challenges.nut)
	AchievementDetails
	{
		ControlName				CNestedPanel
		classname				"AchievementDetails"
		xpos					0
		ypos					0
		zpos					200
		wide					760
		tall					340
		visible					0
		controlSettingsFile		"resource/UI/menus/achievementdetails.res"
	}
}
