"Resource/UI/menus/survival_skills_spectre.res"
{
	// Survival tech tree of a player on the Spectre team: no skills, his two abilities instead (scriptID: 0 Transfer, 1
	// Teleport), each with its name and its slot under it. The focused one is explained on the right
	// (ui/menu_survival_skills.nut).

	LblSpectreTitle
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
		labelText				"#SURVIVAL_SPECTRE_MENU_TITLE"
		textAlignment			center
	}

	BtnSpectreAbility0
	{
		ControlName				BaseModHybridButton
		InheritProperties		CoopStoreButton
		classname				SurvivalSpectreAbilityButtonClass
		scriptID				0
		tabPosition				1
		navLeft					BtnSpectreAbility1
		navRight				BtnSpectreAbility1
		xpos					151
		ypos					84
	}

	LblSpectreAbilityName0
	{
		ControlName				Label
		xpos					119
		ypos					136
		zpos					130
		wide					120
		tall					14
		visible					1
		font					DecalDescFont
		allcaps					0
		fgcolor_override		"204 234 255 255"
		labelText				"#WPN_TRANSFER"
		textAlignment			center
	}

	LblSpectreAbilitySlot0
	{
		ControlName				Label
		xpos					119
		ypos					150
		zpos					130
		wide					120
		tall					12
		visible					1
		font					DecalReqFont
		allcaps					0
		fgcolor_override		"150 180 190 255"
		labelText				"#SURVIVAL_SPECTRE_TRANSFER_SLOT"
		textAlignment			center
	}

	BtnSpectreAbility1
	{
		ControlName				BaseModHybridButton
		InheritProperties		CoopStoreButton
		classname				SurvivalSpectreAbilityButtonClass
		scriptID				1
		navLeft					BtnSpectreAbility0
		navRight				BtnSpectreAbility0
		xpos					261
		ypos					84
	}

	LblSpectreAbilityName1
	{
		ControlName				Label
		xpos					229
		ypos					136
		zpos					130
		wide					120
		tall					14
		visible					1
		font					DecalDescFont
		allcaps					0
		fgcolor_override		"204 234 255 255"
		labelText				"#WPN_TELEPORT"
		textAlignment			center
	}

	LblSpectreAbilitySlot1
	{
		ControlName				Label
		xpos					229
		ypos					150
		zpos					130
		wide					120
		tall					12
		visible					1
		font					DecalReqFont
		allcaps					0
		fgcolor_override		"150 180 190 255"
		labelText				"#SURVIVAL_SPECTRE_TELEPORT_SLOT"
		textAlignment			center
	}
}
