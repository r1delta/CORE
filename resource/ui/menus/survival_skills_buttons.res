"Resource/UI/menus/survival_skills_buttons.res"
{
	// Survival tech tree: one button per skill of the tree, on a grid of 6 columns (74 apart) and 5 rows (62 apart),
	// each with its name under it and a line to the skill it leads to. A row reads left to right:
	//   row 0  the tech type and its own three skills
	//   row 1  Movement Speed 2, Double Jump, Wall Run (slot 4, Movement Speed 1, is the survivors' speed without skills now)
	//   row 2  Frag Grenade and its two ammo skills
	//   row 3  Basic Weapon and its upgrade; Titanfall, which leads to Titan Ordnance and (row 4) Titan Tactical
	//   row 4  Extra HP and Hacking, which need no other skill
	// scriptID is the button's slot; ui/menu_survival_skills.nut gives each slot its skill code.

	// the tech type itself
	BtnSkill0
	{
		ControlName				BaseModHybridButton
		InheritProperties		CoopStoreButton
		classname				SurvivalSkillButtonClass
		scriptID				0
		tabPosition				1
		navUp					BtnSkill16
		navDown					BtnSkill5
		navLeft					BtnSkill3
		navRight				BtnSkill1
		xpos					22
		ypos					0
	}

	LblSkillName0
	{
		ControlName				Label
		xpos					2
		ypos					50
		zpos					130
		wide					96
		tall					12
		visible					1
		font					DecalReqFont
		allcaps					0
		fgcolor_override		"204 234 255 255"
		labelText				""
		textAlignment			center
	}

	// its cooldown skill
	BtnSkill1
	{
		ControlName				BaseModHybridButton
		InheritProperties		CoopStoreButton
		classname				SurvivalSkillButtonClass
		scriptID				1
		navUp					BtnSkill17
		navDown					BtnSkill6
		navLeft					BtnSkill0
		navRight				BtnSkill2
		xpos					96
		ypos					0
	}

	LblSkillName1
	{
		ControlName				Label
		xpos					76
		ypos					50
		zpos					130
		wide					96
		tall					12
		visible					1
		font					DecalReqFont
		allcaps					0
		fgcolor_override		"204 234 255 255"
		labelText				""
		textAlignment			center
	}

	// its duration skill
	BtnSkill2
	{
		ControlName				BaseModHybridButton
		InheritProperties		CoopStoreButton
		classname				SurvivalSkillButtonClass
		scriptID				2
		navUp					BtnSkill10
		navDown					BtnSkill7
		navLeft					BtnSkill1
		navRight				BtnSkill3
		xpos					170
		ypos					0
	}

	LblSkillName2
	{
		ControlName				Label
		xpos					150
		ypos					50
		zpos					130
		wide					96
		tall					12
		visible					1
		font					DecalReqFont
		allcaps					0
		fgcolor_override		"204 234 255 255"
		labelText				""
		textAlignment			center
	}

	// its powered skill
	BtnSkill3
	{
		ControlName				BaseModHybridButton
		InheritProperties		CoopStoreButton
		classname				SurvivalSkillButtonClass
		scriptID				3
		navUp					BtnSkill7
		navDown					BtnSkill7
		navLeft					BtnSkill2
		navRight				BtnSkill0
		xpos					244
		ypos					0
	}

	LblSkillName3
	{
		ControlName				Label
		xpos					224
		ypos					50
		zpos					130
		wide					96
		tall					12
		visible					1
		font					DecalReqFont
		allcaps					0
		fgcolor_override		"204 234 255 255"
		labelText				""
		textAlignment			center
	}

	// Movement Speed 2
	BtnSkill5
	{
		ControlName				BaseModHybridButton
		InheritProperties		CoopStoreButton
		classname				SurvivalSkillButtonClass
		scriptID				5
		navUp					BtnSkill0
		navDown					BtnSkill8
		navLeft					BtnSkill7
		navRight				BtnSkill6
		xpos					22
		ypos					62
	}

	LblSkillName5
	{
		ControlName				Label
		xpos					2
		ypos					112
		zpos					130
		wide					96
		tall					12
		visible					1
		font					DecalReqFont
		allcaps					0
		fgcolor_override		"204 234 255 255"
		labelText				""
		textAlignment			center
	}

	// Double Jump
	BtnSkill6
	{
		ControlName				BaseModHybridButton
		InheritProperties		CoopStoreButton
		classname				SurvivalSkillButtonClass
		scriptID				6
		navUp					BtnSkill1
		navDown					BtnSkill9
		navLeft					BtnSkill5
		navRight				BtnSkill7
		xpos					96
		ypos					62
	}

	LblSkillName6
	{
		ControlName				Label
		xpos					76
		ypos					112
		zpos					130
		wide					96
		tall					12
		visible					1
		font					DecalReqFont
		allcaps					0
		fgcolor_override		"204 234 255 255"
		labelText				""
		textAlignment			center
	}

	// Wall Run
	BtnSkill7
	{
		ControlName				BaseModHybridButton
		InheritProperties		CoopStoreButton
		classname				SurvivalSkillButtonClass
		scriptID				7
		navUp					BtnSkill2
		navDown					BtnSkill10
		navLeft					BtnSkill6
		navRight				BtnSkill5
		xpos					170
		ypos					62
	}

	LblSkillName7
	{
		ControlName				Label
		xpos					150
		ypos					112
		zpos					130
		wide					96
		tall					12
		visible					1
		font					DecalReqFont
		allcaps					0
		fgcolor_override		"204 234 255 255"
		labelText				""
		textAlignment			center
	}

	// Frag Grenade
	BtnSkill8
	{
		ControlName				BaseModHybridButton
		InheritProperties		CoopStoreButton
		classname				SurvivalSkillButtonClass
		scriptID				8
		navUp					BtnSkill5
		navDown					BtnSkill11
		navLeft					BtnSkill10
		navRight				BtnSkill9
		xpos					22
		ypos					124
	}

	LblSkillName8
	{
		ControlName				Label
		xpos					2
		ypos					174
		zpos					130
		wide					96
		tall					12
		visible					1
		font					DecalReqFont
		allcaps					0
		fgcolor_override		"204 234 255 255"
		labelText				""
		textAlignment			center
	}

	// Ordnance Ammo 1
	BtnSkill9
	{
		ControlName				BaseModHybridButton
		InheritProperties		CoopStoreButton
		classname				SurvivalSkillButtonClass
		scriptID				9
		navUp					BtnSkill6
		navDown					BtnSkill12
		navLeft					BtnSkill8
		navRight				BtnSkill10
		xpos					96
		ypos					124
	}

	LblSkillName9
	{
		ControlName				Label
		xpos					76
		ypos					174
		zpos					130
		wide					96
		tall					12
		visible					1
		font					DecalReqFont
		allcaps					0
		fgcolor_override		"204 234 255 255"
		labelText				""
		textAlignment			center
	}

	// Ordnance Ammo 2
	BtnSkill10
	{
		ControlName				BaseModHybridButton
		InheritProperties		CoopStoreButton
		classname				SurvivalSkillButtonClass
		scriptID				10
		navUp					BtnSkill7
		navDown					BtnSkill12
		navLeft					BtnSkill9
		navRight				BtnSkill8
		xpos					170
		ypos					124
	}

	LblSkillName10
	{
		ControlName				Label
		xpos					150
		ypos					174
		zpos					130
		wide					96
		tall					12
		visible					1
		font					DecalReqFont
		allcaps					0
		fgcolor_override		"204 234 255 255"
		labelText				""
		textAlignment			center
	}

	// Basic Weapon
	BtnSkill11
	{
		ControlName				BaseModHybridButton
		InheritProperties		CoopStoreButton
		classname				SurvivalSkillButtonClass
		scriptID				11
		navUp					BtnSkill8
		navDown					BtnSkill16
		navLeft					BtnSkill14
		navRight				BtnSkill12
		xpos					22
		ypos					186
	}

	LblSkillName11
	{
		ControlName				Label
		xpos					2
		ypos					236
		zpos					130
		wide					96
		tall					12
		visible					1
		font					DecalReqFont
		allcaps					0
		fgcolor_override		"204 234 255 255"
		labelText				""
		textAlignment			center
	}

	// Primary Weapon Upgrade
	BtnSkill12
	{
		ControlName				BaseModHybridButton
		InheritProperties		CoopStoreButton
		classname				SurvivalSkillButtonClass
		scriptID				12
		navUp					BtnSkill9
		navDown					BtnSkill17
		navLeft					BtnSkill11
		navRight				BtnSkill13
		xpos					96
		ypos					186
	}

	LblSkillName12
	{
		ControlName				Label
		xpos					76
		ypos					236
		zpos					130
		wide					96
		tall					12
		visible					1
		font					DecalReqFont
		allcaps					0
		fgcolor_override		"204 234 255 255"
		labelText				""
		textAlignment			center
	}

	// Titanfall
	BtnSkill13
	{
		ControlName				BaseModHybridButton
		InheritProperties		CoopStoreButton
		classname				SurvivalSkillButtonClass
		scriptID				13
		navUp					BtnSkill7
		navDown					BtnSkill15
		navLeft					BtnSkill12
		navRight				BtnSkill14
		xpos					318
		ypos					186
	}

	LblSkillName13
	{
		ControlName				Label
		xpos					298
		ypos					236
		zpos					130
		wide					96
		tall					12
		visible					1
		font					DecalReqFont
		allcaps					0
		fgcolor_override		"204 234 255 255"
		labelText				""
		textAlignment			center
	}

	// Titan Ordnance
	BtnSkill14
	{
		ControlName				BaseModHybridButton
		InheritProperties		CoopStoreButton
		classname				SurvivalSkillButtonClass
		scriptID				14
		navUp					BtnSkill7
		navDown					BtnSkill15
		navLeft					BtnSkill13
		navRight				BtnSkill11
		xpos					392
		ypos					186
	}

	LblSkillName14
	{
		ControlName				Label
		xpos					372
		ypos					236
		zpos					130
		wide					96
		tall					12
		visible					1
		font					DecalReqFont
		allcaps					0
		fgcolor_override		"204 234 255 255"
		labelText				""
		textAlignment			center
	}

	// Titan Tactical
	BtnSkill15
	{
		ControlName				BaseModHybridButton
		InheritProperties		CoopStoreButton
		classname				SurvivalSkillButtonClass
		scriptID				15
		navUp					BtnSkill14
		navDown					BtnSkill3
		navLeft					BtnSkill17
		navRight				BtnSkill16
		xpos					392
		ypos					248
	}

	LblSkillName15
	{
		ControlName				Label
		xpos					372
		ypos					298
		zpos					130
		wide					96
		tall					12
		visible					1
		font					DecalReqFont
		allcaps					0
		fgcolor_override		"204 234 255 255"
		labelText				""
		textAlignment			center
	}

	// Extra HP
	BtnSkill16
	{
		ControlName				BaseModHybridButton
		InheritProperties		CoopStoreButton
		classname				SurvivalSkillButtonClass
		scriptID				16
		navUp					BtnSkill11
		navDown					BtnSkill0
		navLeft					BtnSkill15
		navRight				BtnSkill17
		xpos					22
		ypos					248
	}

	LblSkillName16
	{
		ControlName				Label
		xpos					2
		ypos					298
		zpos					130
		wide					96
		tall					12
		visible					1
		font					DecalReqFont
		allcaps					0
		fgcolor_override		"204 234 255 255"
		labelText				""
		textAlignment			center
	}

	// Hacking
	BtnSkill17
	{
		ControlName				BaseModHybridButton
		InheritProperties		CoopStoreButton
		classname				SurvivalSkillButtonClass
		scriptID				17
		navUp					BtnSkill12
		navDown					BtnSkill1
		navLeft					BtnSkill16
		navRight				BtnSkill15
		xpos					96
		ypos					248
	}

	LblSkillName17
	{
		ControlName				Label
		xpos					76
		ypos					298
		zpos					130
		wide					96
		tall					12
		visible					1
		font					DecalReqFont
		allcaps					0
		fgcolor_override		"204 234 255 255"
		labelText				""
		textAlignment			center
	}

	// Lines from a skill to the one it leads to (button frames are drawn 5 units inside their 56)
	LineSkill0To1
	{
		ControlName				Label
		xpos					73
		ypos					28
		zpos					90
		wide					28
		tall					1
		visible					1
		labelText				""
		bgcolor_override		"150 180 190 160"
		paintbackground			1
	}

	LineSkill1To2
	{
		ControlName				Label
		xpos					147
		ypos					28
		zpos					90
		wide					28
		tall					1
		visible					1
		labelText				""
		bgcolor_override		"150 180 190 160"
		paintbackground			1
	}

	LineSkill2To3
	{
		ControlName				Label
		xpos					221
		ypos					28
		zpos					90
		wide					28
		tall					1
		visible					1
		labelText				""
		bgcolor_override		"150 180 190 160"
		paintbackground			1
	}

	LineSkill5To6
	{
		ControlName				Label
		xpos					73
		ypos					90
		zpos					90
		wide					28
		tall					1
		visible					1
		labelText				""
		bgcolor_override		"150 180 190 160"
		paintbackground			1
	}

	LineSkill6To7
	{
		ControlName				Label
		xpos					147
		ypos					90
		zpos					90
		wide					28
		tall					1
		visible					1
		labelText				""
		bgcolor_override		"150 180 190 160"
		paintbackground			1
	}

	LineSkill8To9
	{
		ControlName				Label
		xpos					73
		ypos					152
		zpos					90
		wide					28
		tall					1
		visible					1
		labelText				""
		bgcolor_override		"150 180 190 160"
		paintbackground			1
	}

	LineSkill9To10
	{
		ControlName				Label
		xpos					147
		ypos					152
		zpos					90
		wide					28
		tall					1
		visible					1
		labelText				""
		bgcolor_override		"150 180 190 160"
		paintbackground			1
	}

	LineSkill11To12
	{
		ControlName				Label
		xpos					73
		ypos					214
		zpos					90
		wide					28
		tall					1
		visible					1
		labelText				""
		bgcolor_override		"150 180 190 160"
		paintbackground			1
	}

	LineSkill13To14
	{
		ControlName				Label
		xpos					369
		ypos					214
		zpos					90
		wide					28
		tall					1
		visible					1
		labelText				""
		bgcolor_override		"150 180 190 160"
		paintbackground			1
	}

	LineSkill13To15Down
	{
		ControlName				Label
		xpos					381
		ypos					214
		zpos					90
		wide					1
		tall					63
		visible					1
		labelText				""
		bgcolor_override		"150 180 190 160"
		paintbackground			1
	}

	LineSkill13To15
	{
		ControlName				Label
		xpos					381
		ypos					276
		zpos					90
		wide					16
		tall					1
		visible					1
		labelText				""
		bgcolor_override		"150 180 190 160"
		paintbackground			1
	}
}
