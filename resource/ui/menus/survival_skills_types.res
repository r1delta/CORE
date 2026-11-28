"Resource/UI/menus/survival_skills_types.res"
{
	// Survival tech tree before a tech type is chosen: the three tech types (scriptID is the type the SelectTechtree
	// command takes: 0 Ghost, 1 Engineer, 2 Enhanced Human), each with its name and its tactical ability under it, and
	// the Auto-Spend switch (ui/menu_survival_skills.nut).

	LblSelectTechType
	{
		ControlName				Label
		xpos					0
		ypos					24
		zpos					130
		wide					468
		tall					22
		visible					1
		font					DecalNameFont
		allcaps					1
		fgcolor_override		"230 161 23 255"
		labelText				"#SELECT_TECH_TYPE"
		textAlignment			center
	}

	BtnTechType0
	{
		ControlName				BaseModHybridButton
		InheritProperties		CoopStoreButton
		classname				SurvivalTechTypeButtonClass
		scriptID				0
		tabPosition				1
		navUp					BtnAutoSpend
		navDown					BtnAutoSpend
		navLeft					BtnTechType2
		navRight				BtnTechType1
		xpos					96
		ypos					84
	}

	LblTechTypeName0
	{
		ControlName				Label
		xpos					64
		ypos					136
		zpos					130
		wide					120
		tall					14
		visible					1
		font					DecalDescFont
		allcaps					0
		fgcolor_override		"204 234 255 255"
		labelText				"#TECH_ASSASSIN_TEXT"
		textAlignment			center
	}

	LblTechTypeSkill0
	{
		ControlName				Label
		xpos					64
		ypos					150
		zpos					130
		wide					120
		tall					12
		visible					1
		font					DecalReqFont
		allcaps					0
		fgcolor_override		"150 180 190 255"
		labelText				"#SKILL_ASSASSIN_TEXT"
		textAlignment			center
	}

	BtnTechType1
	{
		ControlName				BaseModHybridButton
		InheritProperties		CoopStoreButton
		classname				SurvivalTechTypeButtonClass
		scriptID				1
		navUp					BtnAutoSpend
		navDown					BtnAutoSpend
		navLeft					BtnTechType0
		navRight				BtnTechType2
		xpos					206
		ypos					84
	}

	LblTechTypeName1
	{
		ControlName				Label
		xpos					174
		ypos					136
		zpos					130
		wide					120
		tall					14
		visible					1
		font					DecalDescFont
		allcaps					0
		fgcolor_override		"204 234 255 255"
		labelText				"#TECH_ENGINEER_TEXT"
		textAlignment			center
	}

	LblTechTypeSkill1
	{
		ControlName				Label
		xpos					174
		ypos					150
		zpos					130
		wide					120
		tall					12
		visible					1
		font					DecalReqFont
		allcaps					0
		fgcolor_override		"150 180 190 255"
		labelText				"#SKILL_ENGINEER_TEXT"
		textAlignment			center
	}

	BtnTechType2
	{
		ControlName				BaseModHybridButton
		InheritProperties		CoopStoreButton
		classname				SurvivalTechTypeButtonClass
		scriptID				2
		navUp					BtnAutoSpend
		navDown					BtnAutoSpend
		navLeft					BtnTechType1
		navRight				BtnTechType0
		xpos					316
		ypos					84
	}

	LblTechTypeName2
	{
		ControlName				Label
		xpos					284
		ypos					136
		zpos					130
		wide					120
		tall					14
		visible					1
		font					DecalDescFont
		allcaps					0
		fgcolor_override		"204 234 255 255"
		labelText				"#TECH_SUPER_HUMAN_TEXT"
		textAlignment			center
	}

	LblTechTypeSkill2
	{
		ControlName				Label
		xpos					284
		ypos					150
		zpos					130
		wide					120
		tall					12
		visible					1
		font					DecalReqFont
		allcaps					0
		fgcolor_override		"150 180 190 255"
		labelText				"#SKILL_SUPER_HUMAN_TEXT"
		textAlignment			center
	}

	BtnAutoSpend
	{
		ControlName				BaseModHybridButton
		InheritProperties		CoopStoreButton
		classname				SurvivalAutoSpendButtonClass
		navUp					BtnTechType1
		navDown					BtnTechType1
		navLeft					BtnAutoSpend
		navRight				BtnAutoSpend
		xpos					206
		ypos					196
	}

	LblAutoSpend
	{
		ControlName				Label
		xpos					134
		ypos					248
		zpos					130
		wide					200
		tall					14
		visible					1
		font					DecalDescFont
		allcaps					0
		fgcolor_override		"204 234 255 255"
		labelText				""
		textAlignment			center
	}
}
