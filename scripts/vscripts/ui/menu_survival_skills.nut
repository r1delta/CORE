// Survival tech tree menu. Titanfall Online drew it as an HTML page (uiresources/src/survival/neosurvival.js); this is
// that page as a game menu laid out like the decal menu (survival_skills.menu): the tech type picker or the tree of
// skill buttons on the left, the Tech Points and the focused button's picture, name, description and state on the right.
// A player on the Spectre team has no skills: his menu shows his two abilities instead, and explains the focused one.
//
// The menu keeps no state of its own. The server sends ServerCallback_SurvivalSkillState whenever the player's Tech
// Points or learned skills change, also while the menu is closed, and the buttons only send client commands:
// "SelectTechtree <type> <true|false>" (the tech type and Auto-Spend) and "UnLockSkill <skill code>".
// ServerCallback_SurvivalOpenSkillMenu opens the menu, saying whether the player is a Spectre; back, escape and the
// scoreboard key (TAB, BACK on a gamepad: the scoreboard is off in Survival and its key asks the server for this menu)
// close it.

// Skills in a tech type's own branch: the type itself, then its cooldown skill, its Pilot Kit and its duration skill. They
// take the first button slots; the skills every type has take the rest (survival_skills_buttons.res).
const SURVIVAL_SKILLS_BRANCH_LENGTH = 4
const SURVIVAL_SKILLS_AUTO_SPEND_IMAGE = "../ui/menu/items/passive_icons/enhanced_titan_ai"

enum eSurvivalSkillState
{
	LEARNED
	AVAILABLE		// can be learned now
	NO_POINTS		// could be learned, but there is no Tech Point to spend
	NEEDS_SKILL		// the skill before it is not learned
	NEEDS_SPENT		// too few skills learned so far
}

function main()
{
	Globalize( InitSurvivalSkillsMenu )
	Globalize( ServerCallback_SurvivalSkillState )
	Globalize( ServerCallback_SurvivalOpenSkillMenu )
	Globalize( ServerCallback_SurvivalCloseSkillMenu )

	file.menu <- null
	file.treePanel <- null
	file.typesPanel <- null
	file.spectrePanel <- null
	file.skillButtons <- {}		// button slot (scriptID in survival_skills_buttons.res) -> button
	file.typeButtons <- {}		// tech type -> button
	file.spectreButtons <- {}	// index into file.spectreAbilities -> button
	file.autoSpendButton <- null
	file.focusedButton <- null
	file.closeKeysBound <- false
	file.closeKeyPressed <- null	// SurvivalSkills_OnCloseKeyPressed bound to this file: registered and taken off as one function

	file.skillTree <- null
	file.remainingPoints <- 0
	file.learnedMask <- 0			// bit ( skill code - 1 ) is set for every learned skill
	file.autoSpend <- false			// the picker's Auto-Spend switch, sent with the tech type
	file.requested <- {}			// asked of the server since its last state: skill codes, and "type" for a tech type
	file.spectre <- false			// the menu was opened by a player on the Spectre team

	// A Spectre player's abilities (GiveSpectreWeapons in mp/_gamemode_survival.nut), by scriptID in
	// survival_skills_spectre.res. The pictures are those of the HUD icons the abilities have (HUD/dpad_cloak, HUD/dpad_sonar).
	local abilityIcons = "../ui/menu/items/ability_icons/"
	file.spectreAbilities <- [
		{ name = "#WPN_TRANSFER", slot = "#SURVIVAL_SPECTRE_TRANSFER_SLOT", desc = "#SURVIVAL_SPECTRE_TRANSFER_DESC", image = abilityIcons + "cloak" },
		{ name = "#WPN_TELEPORT", slot = "#SURVIVAL_SPECTRE_TELEPORT_SLOT", desc = "#SURVIVAL_SPECTRE_TELEPORT_DESC", image = abilityIcons + "sonar" }
	]

	// Tech types in the order the SelectTechtree command numbers them. skills: the type's own branch (g_BaseSkills in
	// neosurvival.js). tactical: the ability the server gives for the type.
	file.techTypes <- [
		{ name = "#TECH_ASSASSIN_TEXT", uses = "#SKILL_ASSASSIN_TEXT", tactical = "mp_ability_cloak", skills = [ 1, 11, 12, 13 ] },
		{ name = "#TECH_ENGINEER_TEXT", uses = "#SKILL_ENGINEER_TEXT", tactical = "mp_ability_sonar", skills = [ 2, 14, 15, 16 ] },
		{ name = "#TECH_SUPER_HUMAN_TEXT", uses = "#SKILL_SUPER_HUMAN_TEXT", tactical = "mp_ability_heal", skills = [ 3, 17, 18, 19 ] }
	]

	// The skills every tech type has, by button slot (slot 4 was Movement Speed 1, the survivors' speed without skills now):
	// Movement Speed 2, Double Jump, Wall Run / Frag Grenade and its two ammo skills / Basic Weapon and its upgrade /
	// Titanfall, Titan Ordnance, Titan Tactical / Extra HP, Hacking.
	file.commonSkills <- { [5] = 5, [6] = 6, [7] = 7, [8] = 20, [9] = 21, [10] = 22, [11] = 9, [12] = 10, [13] = 23, [14] = 24, [15] = 25, [16] = 8, [17] = 26 }

	// Picture and description by skill code. image null: the picture of the item the skill gives
	// (SurvivalSkills_GetSkillItem). desc null: that item's own description; a desc of a skill with an item takes the
	// item's name as %s1.
	local items = "../ui/menu/items/"
	file.skillInfo <- {}
	foreach ( techType in file.techTypes )
	{
		file.skillInfo[ techType.skills[0] ] <- { image = null, desc = null }
		file.skillInfo[ techType.skills[1] ] <- { image = items + "passive_icons/power_cell", desc = "#SURVIVAL_SKILLS_DESC_COOL_TIME" }
		file.skillInfo[ techType.skills[2] ] <- { image = null, desc = null }	// the Pilot Kit's own picture and description
		file.skillInfo[ techType.skills[3] ] <- { image = items + "passive_icons/doomed_time", desc = "#SURVIVAL_SKILLS_DESC_DURATION" }
	}
	// the Radar type's Minion Detector is not the Pilot Kit: it reaches SURVIVAL_MINION_DETECTOR_RADIUS (mp/_gamemode_survival.nut)
	file.skillInfo[ 15 ] <- { image = items + "passive_icons/minimap_ai", desc = "#SURVIVAL_SKILLS_DESC_MINION_DETECTOR" }
	file.skillInfo[ 5 ] <- { image = items + "passive_icons/run_and_gun", desc = "#SURVIVAL_SKILLS_DESC_MOVE_SPEED_2" }
	file.skillInfo[ 6 ] <- { image = items + "passive_icons/auto_eject", desc = "#SURVIVAL_SKILLS_DESC_DOUBLE_JUMP" }
	file.skillInfo[ 7 ] <- { image = items + "passive_icons/wall_runner", desc = "#SURVIVAL_SKILLS_DESC_WALL_RUN" }
	file.skillInfo[ 8 ] <- { image = items + "passive_icons/shield_regen", desc = "#SURVIVAL_SKILLS_DESC_MAX_HP" }
	file.skillInfo[ 9 ] <- { image = null, desc = "#SURVIVAL_SKILLS_DESC_PRIMARY_WEAPON" }
	file.skillInfo[ 10 ] <- { image = items + "mod_icons/instant_shot", desc = "#SURVIVAL_SKILLS_DESC_PRIMARY_UP" }
	file.skillInfo[ 20 ] <- { image = null, desc = "#SURVIVAL_SKILLS_DESC_ORDNANCE" }
	file.skillInfo[ 21 ] <- { image = items + "passive_icons/ordnance_pack", desc = "#SURVIVAL_SKILLS_DESC_ORDNANCE_AMMO_1" }
	file.skillInfo[ 22 ] <- { image = items + "passive_icons/ordnance_pack", desc = "#SURVIVAL_SKILLS_DESC_ORDNANCE_AMMO_2" }
	file.skillInfo[ 23 ] <- { image = items + "passive_icons/turbo_drop", desc = "#SURVIVAL_SKILLS_DESC_TITAN" }
	file.skillInfo[ 24 ] <- { image = items + "ability_icons/salvo_rockets", desc = "#SURVIVAL_SKILLS_DESC_TITAN_ORDNANCE" }
	file.skillInfo[ 25 ] <- { image = items + "ability_icons/vortex", desc = "#SURVIVAL_SKILLS_DESC_TITAN_TACTICAL" }
	file.skillInfo[ 26 ] <- { image = items + "passive_icons/icepick", desc = "#SURVIVAL_SKILLS_DESC_HACKING" }
}

function InitSurvivalSkillsMenu( menu )
{
	file.menu = menu
	file.skillTree = GetSurvivalSkillTree()
	file.treePanel = menu.GetChild( "SurvivalSkillsTreePanel" )
	file.typesPanel = menu.GetChild( "SurvivalSkillsTypesPanel" )
	file.spectrePanel = menu.GetChild( "SurvivalSkillsSpectrePanel" )

	foreach ( button in GetElementsByClassname( menu, "SurvivalSkillButtonClass" ) )
	{
		local slot = button.GetScriptID().tointeger()
		button.s.slot <- slot
		button.s.code <- 0 // set when the tree is drawn: the first slots depend on the tech type
		button.s.nameLabel <- file.treePanel.GetChild( "LblSkillName" + slot )
		button.AddEventHandler( UIE_CLICK, Bind( SurvivalSkills_OnSkillButton_Activate ) )
		button.AddEventHandler( UIE_GET_FOCUS, Bind( SurvivalSkills_OnButton_Focused ) )
		file.skillButtons[ slot ] <- button
	}
	Assert( file.skillButtons.len() == SURVIVAL_SKILLS_BRANCH_LENGTH + file.commonSkills.len(), "survival_skills_buttons.res does not have one button per skill slot" )

	foreach ( button in GetElementsByClassname( menu, "SurvivalTechTypeButtonClass" ) )
	{
		local techType = button.GetScriptID().tointeger()
		button.s.techType <- techType
		button.AddEventHandler( UIE_CLICK, Bind( SurvivalSkills_OnTechTypeButton_Activate ) )
		button.AddEventHandler( UIE_GET_FOCUS, Bind( SurvivalSkills_OnButton_Focused ) )
		file.typeButtons[ techType ] <- button
	}
	Assert( file.typeButtons.len() == file.techTypes.len(), "survival_skills_types.res does not have one button per tech type" )

	foreach ( button in GetElementsByClassname( menu, "SurvivalSpectreAbilityButtonClass" ) )
	{
		local ability = button.GetScriptID().tointeger()
		button.s.ability <- ability
		button.AddEventHandler( UIE_GET_FOCUS, Bind( SurvivalSkills_OnButton_Focused ) )
		file.spectreButtons[ ability ] <- button
	}
	Assert( file.spectreButtons.len() == file.spectreAbilities.len(), "survival_skills_spectre.res does not have one button per Spectre ability" )

	// The long text of a Spectre ability runs on into the places of the cost and requirement lines, which a Spectre has no
	// use for (SurvivalSkills_FitDescription)
	file.labelHeights <- {}
	foreach ( name in [ "LblSkillDesc", "LblSkillCost", "LblSkillRequires" ] )
		file.labelHeights[ name ] <- menu.GetChild( name ).GetSize()[1]

	file.autoSpendButton = GetElementsByClassname( menu, "SurvivalAutoSpendButtonClass" )[0]
	file.autoSpendButton.AddEventHandler( UIE_CLICK, Bind( SurvivalSkills_OnAutoSpendButton_Activate ) )
	file.autoSpendButton.AddEventHandler( UIE_GET_FOCUS, Bind( SurvivalSkills_OnButton_Focused ) )

	AddMenuEventHandler( menu, eUIEvent.MENU_OPEN, OnOpenSurvivalSkillsMenu )
	AddMenuEventHandler( menu, eUIEvent.MENU_CLOSE, OnCloseSurvivalSkillsMenu )
	file.closeKeyPressed = Bind( SurvivalSkills_OnCloseKeyPressed )
}

//////////////////////////////////////////////////////////////////////
// Server callbacks
//////////////////////////////////////////////////////////////////////

// learnedMask has bit ( skill code - 1 ) set for every learned skill; the tech type is whichever of codes 1 to 3 is in
// it (none: not chosen yet). totalPoints, every point earned so far, is not shown: the page showed the points left.
function ServerCallback_SurvivalSkillState( remainingPoints, totalPoints, learnedMask )
{
	local learnedBefore = file.learnedMask
	file.remainingPoints = remainingPoints
	file.learnedMask = learnedMask
	file.requested = {}

	if ( uiGlobal.activeMenu != file.menu )
		return

	if ( learnedMask & ~learnedBefore )
		EmitUISound( "BlackMarket_Purchase_Success" )

	SurvivalSkills_Refresh()
}

// In a match only, and never over another menu or a dialog. spectre: 1 for a player on the Spectre team.
function ServerCallback_SurvivalOpenSkillMenu( spectre )
{
	if ( !IsConnected() || IsLobby() )
		return

	if ( uiGlobal.activeMenu != null || uiGlobal.activeDialog != null )
		return

	file.spectre = spectre != 0
	AdvanceMenu( file.menu )
}

function ServerCallback_SurvivalCloseSkillMenu()
{
	if ( uiGlobal.activeMenu == file.menu )
		CloseTopMenu()
}

//////////////////////////////////////////////////////////////////////
// Opening and closing
//////////////////////////////////////////////////////////////////////

function OnOpenSurvivalSkillsMenu()
{
	// A listen server with one player pauses while a menu is open, which would hold the server's answers to this
	// menu's commands until it closes.
	ClientCommand( "unpause nomsg" )

	file.requested = {}

	if ( !file.closeKeysBound )
	{
		RegisterButtonPressedCallback( KEY_TAB, file.closeKeyPressed )
		RegisterButtonPressedCallback( BUTTON_BACK, file.closeKeyPressed )
		file.closeKeysBound = true
	}

	SurvivalSkills_Refresh( true )
}

function OnCloseSurvivalSkillsMenu()
{
	if ( file.closeKeysBound )
	{
		DeregisterButtonPressedCallback( KEY_TAB, file.closeKeyPressed )
		DeregisterButtonPressedCallback( BUTTON_BACK, file.closeKeyPressed )
		file.closeKeysBound = false
	}
}

function SurvivalSkills_OnCloseKeyPressed( button )
{
	if ( uiGlobal.activeMenu == file.menu && uiGlobal.activeDialog == null )
		CloseTopMenu()
}

//////////////////////////////////////////////////////////////////////
// Skill state
//////////////////////////////////////////////////////////////////////

function SurvivalSkills_IsLearned( code )
{
	return ( file.learnedMask & ( 1 << ( code - 1 ) ) ) != 0
}

// The chosen tech type (index into file.techTypes), or -1 before one is chosen.
function SurvivalSkills_GetTechType()
{
	foreach ( index, techType in file.techTypes )
	{
		if ( SurvivalSkills_IsLearned( techType.skills[0] ) )
			return index
	}

	return -1
}

// What the tree's used_skill_point is measured against. The page compared it with the points earned less the points
// left; the server starts a player at one point earned and none left, so that is the tech type and every skill learned
// since: the number of learned skills.
function SurvivalSkills_GetSpentPoints()
{
	local spent = 0
	for ( local code = 1; code <= SURVIVAL_SKILL_COUNT; code++ )
	{
		if ( SurvivalSkills_IsLearned( code ) )
			spent++
	}

	return spent
}

// As the page's UpdateAllIconState and its skill click: a skill can be learned once the skill before it is learned,
// used_skill_point points are spent (not a price: every skill costs one point) and there is a point to spend.
function SurvivalSkills_GetSkillState( code )
{
	if ( SurvivalSkills_IsLearned( code ) )
		return eSurvivalSkillState.LEARNED

	local skill = file.skillTree[ code ]
	if ( skill.precondition_skill != 0 && !SurvivalSkills_IsLearned( skill.precondition_skill ) )
		return eSurvivalSkillState.NEEDS_SKILL

	if ( SurvivalSkills_GetSpentPoints() < skill.used_skill_point )
		return eSurvivalSkillState.NEEDS_SPENT

	if ( file.remainingPoints < 1 )
		return eSurvivalSkillState.NO_POINTS

	return eSurvivalSkillState.AVAILABLE
}

function SurvivalSkills_GetSlotCode( slot, techType )
{
	if ( slot < SURVIVAL_SKILLS_BRANCH_LENGTH )
		return file.techTypes[ techType ].skills[ slot ]

	return file.commonSkills[ slot ]
}

// The item a skill gives, or null: a tech type stands for the type's tactical, and the tree's script_string names the item
// of the skills that give one ("SetPrimaryWeapon mp_weapon_g2", "GivePassive pas_run_and_gun").
function SurvivalSkills_GetSkillItem( code )
{
	foreach ( techType in file.techTypes )
	{
		if ( code == techType.skills[0] )
			return techType.tactical
	}

	local command = split( file.skillTree[ code ].script_string, " " )
	if ( command.len() == 2 && ItemDefined( command[1] ) )
		return command[1]

	return null
}

// An item's picture: its square icon, or for a weapon without one its menu picture, three times as wide as it is tall.
function SurvivalSkills_GetItemPicture( item )
{
	local icon = GetItemIcon( item )
	if ( icon != null )
		return { image = icon, wide = false }

	return { image = GetItemImage( item ), wide = true }
}

function SurvivalSkills_GetSkillPicture( code )
{
	local image = file.skillInfo[ code ].image
	if ( image != null )
		return { image = image, wide = false }

	local item = SurvivalSkills_GetSkillItem( code )
	Assert( item != null, "Survival skill " + code + " has no picture" )
	return SurvivalSkills_GetItemPicture( item )
}

//////////////////////////////////////////////////////////////////////
// Buttons
//////////////////////////////////////////////////////////////////////

function SurvivalSkills_OnButton_Focused( button )
{
	file.focusedButton = button
	SurvivalSkills_UpdateInfoPanel()
}

function SurvivalSkills_OnSkillButton_Activate( button )
{
	if ( SurvivalSkills_GetTechType() < 0 )
		return

	local code = button.s.code
	local state = SurvivalSkills_GetSkillState( code )
	if ( state == eSurvivalSkillState.LEARNED )
		return

	if ( state != eSurvivalSkillState.AVAILABLE )
	{
		EmitUISound( "BlackMarket_Purchase_Fail" )
		return
	}

	// asked once until the server's next state: a second click would spend another point on the same skill
	if ( code in file.requested )
		return

	file.requested[ code ] <- true
	ClientCommand( "UnLockSkill " + code )
}

function SurvivalSkills_OnTechTypeButton_Activate( button )
{
	if ( SurvivalSkills_GetTechType() >= 0 || "type" in file.requested )
		return

	file.requested[ "type" ] <- true
	ClientCommand( "SelectTechtree " + button.s.techType + " " + ( file.autoSpend ? "true" : "false" ) )
}

function SurvivalSkills_OnAutoSpendButton_Activate( button )
{
	file.autoSpend = !file.autoSpend
	SurvivalSkills_Refresh()
}

//////////////////////////////////////////////////////////////////////
// Drawing
//////////////////////////////////////////////////////////////////////

// The page a button is on: its panel
function SurvivalSkills_GetButtonPage( button )
{
	if ( "slot" in button.s )
		return file.treePanel
	if ( "ability" in button.s )
		return file.spectrePanel
	return file.typesPanel	// a tech type or the Auto-Spend switch
}

// The page shown: a Spectre's abilities, else the picker until the server says a tech type is chosen, then the tree
function SurvivalSkills_GetPage()
{
	if ( file.spectre )
		return file.spectrePanel
	return SurvivalSkills_GetTechType() >= 0 ? file.treePanel : file.typesPanel
}

// Shows the page the player is on. The focus goes to the last focused button when the menu opens (setFocus), and to the
// shown page's first button when it was on a page now hidden.
function SurvivalSkills_Refresh( setFocus = false )
{
	local techType = SurvivalSkills_GetTechType()
	local page = SurvivalSkills_GetPage()

	foreach ( panel in [ file.typesPanel, file.treePanel, file.spectrePanel ] )
	{
		if ( panel == page )
			panel.Show()
		else
			panel.Hide()
	}

	if ( page == file.treePanel )
		SurvivalSkills_UpdateTree( techType )
	else if ( page == file.typesPanel )
		SurvivalSkills_UpdatePicker()
	else
		SurvivalSkills_UpdateSpectreAbilities()

	// a Spectre has no tech type and no Tech Points
	file.menu.GetChild( "LblTechType" ).SetText( page == file.treePanel ? file.techTypes[ techType ].name : "" )
	file.menu.GetChild( "LblTechPoints" ).SetText( file.spectre ? "" : file.remainingPoints.tostring() )
	file.menu.GetChild( "LblTechPointsCaption" ).SetText( file.spectre ? "" : "#SKILL_TECH_POINT_TEXT" )

	local focused = file.focusedButton
	if ( focused == null || SurvivalSkills_GetButtonPage( focused ) != page )
	{
		if ( page == file.treePanel )
			focused = file.skillButtons[0]
		else if ( page == file.typesPanel )
			focused = file.typeButtons[0]
		else
			focused = file.spectreButtons[0]
		setFocus = true
	}

	file.focusedButton = focused
	if ( setFocus )
		focused.SetFocused()
	SurvivalSkills_UpdateInfoPanel()
}

function SurvivalSkills_UpdateTree( techType )
{
	foreach ( slot, button in file.skillButtons )
	{
		local code = SurvivalSkills_GetSlotCode( slot, techType )
		local state = SurvivalSkills_GetSkillState( code )
		local usable = state == eSurvivalSkillState.LEARNED || state == eSurvivalSkillState.AVAILABLE

		button.s.code = code
		// learned: the lit frame. Needing another skill or more skills learned: the lock. Without a point to spend the
		// picture is only dimmed.
		button.SetSelected( state == eSurvivalSkillState.LEARNED )
		button.SetLocked( state == eSurvivalSkillState.NEEDS_SKILL || state == eSurvivalSkillState.NEEDS_SPENT )
		SurvivalSkills_SetButtonPicture( button, SurvivalSkills_GetSkillPicture( code ), usable ? 255 : 100 )

		local label = button.s.nameLabel
		label.SetText( file.skillTree[ code ].print_name )
		if ( state == eSurvivalSkillState.LEARNED )
			label.SetColor( 204, 234, 255, 255 )
		else if ( state == eSurvivalSkillState.AVAILABLE )
			label.SetColor( 87, 242, 211, 255 )
		else
			label.SetColor( 130, 140, 150, 255 )
	}
}

function SurvivalSkills_UpdatePicker()
{
	// the tech types' frames are lit: the ability icons are dark shapes, drawn for a light background
	foreach ( index, button in file.typeButtons )
	{
		button.SetSelected( true )
		SurvivalSkills_SetButtonPicture( button, SurvivalSkills_GetItemPicture( file.techTypes[ index ].tactical ), 255 )
	}

	// the switch is lit while on, dimmed while off
	file.autoSpendButton.SetSelected( file.autoSpend )
	SurvivalSkills_SetButtonPicture( file.autoSpendButton, { image = SURVIVAL_SKILLS_AUTO_SPEND_IMAGE, wide = false }, file.autoSpend ? 255 : 110 )
	file.typesPanel.GetChild( "LblAutoSpend" ).SetText( file.autoSpend ? "#SURVIVAL_SKILLS_AUTO_ON" : "#SURVIVAL_SKILLS_AUTO_OFF" )
}

function SurvivalSkills_UpdateSpectreAbilities()
{
	// lit frames, as on the picker: the ability icons are dark shapes, drawn for a light background
	foreach ( index, button in file.spectreButtons )
	{
		button.SetSelected( true )
		SurvivalSkills_SetButtonPicture( button, { image = file.spectreAbilities[ index ].image, wide = false }, 255 )
	}
}

// Sets a button's picture (the scheme's CoopStoreButton has one square picture, UnlockNormal, a little inside its
// frame). A wide picture is made as wide as the frame's inside at three to one, centred where the square is. The sizes
// are the picture's own, in pixels at the current resolution, saved the first time.
function SurvivalSkills_SetButtonPicture( button, picture, alpha )
{
	local image = button.GetChild( "UnlockNormal" )
	if ( !( "pictureWide" in button.s ) )
	{
		button.s.pictureWide <- false
		button.s.pictureSize <- image.GetSize()
		button.s.picturePos <- image.GetPos()
	}

	image.SetImage( picture.image )
	image.SetAlpha( alpha )

	if ( button.s.pictureWide == picture.wide )
		return
	button.s.pictureWide = picture.wide

	local size = button.s.pictureSize
	local pos = button.s.picturePos
	if ( picture.wide )
	{
		local width = size[0] + pos[0]
		local height = width / 3
		image.SetWidth( width )
		image.SetHeight( height )
		image.SetPos( pos[0] / 2, pos[1] + ( size[1] - height ) / 2 )
	}
	else
	{
		image.SetWidth( size[0] )
		image.SetHeight( size[1] )
		image.SetPos( pos[0], pos[1] )
	}
}

// Sets one of the info panel's labels; arg fills the text's %s1.
function SurvivalSkills_SetInfoText( labelName, text, arg = null )
{
	local label = file.menu.GetChild( labelName )
	if ( arg == null )
		label.SetText( text )
	else
		label.SetText( text, arg )
}

// The info panel's picture: the square one, or the wide one for a weapon's menu picture (survival_skills.menu).
function SurvivalSkills_SetInfoPicture( picture )
{
	local shown = file.menu.GetChild( picture.wide ? "SkillIconWide" : "SkillIcon" )
	local hidden = file.menu.GetChild( picture.wide ? "SkillIcon" : "SkillIconWide" )
	shown.SetImage( picture.image )
	shown.Show()
	hidden.Hide()
}

function SurvivalSkills_UpdateInfoPanel()
{
	local button = file.focusedButton
	if ( button == null )
		return

	// a button of the hidden page can take the focus while the menu opens, before the pages are drawn
	if ( SurvivalSkills_GetButtonPage( button ) != SurvivalSkills_GetPage() )
		return

	if ( "slot" in button.s )
		SurvivalSkills_UpdateSkillInfo( button.s.code, SurvivalSkills_GetTechType() )
	else if ( "techType" in button.s )
		SurvivalSkills_UpdateTechTypeInfo( button.s.techType )
	else if ( "ability" in button.s )
		SurvivalSkills_UpdateSpectreAbilityInfo( button.s.ability )
	else
		SurvivalSkills_UpdateAutoSpendInfo()

	SurvivalSkills_FitDescription()
}

// The description takes the heights of the cost and requirement lines on the Spectre page, where they are empty: an
// ability's explanation is longer than a skill's description
function SurvivalSkills_FitDescription()
{
	local descHeight = file.labelHeights[ "LblSkillDesc" ]
	foreach ( name in [ "LblSkillCost", "LblSkillRequires" ] )
	{
		local height = file.labelHeights[ name ]
		if ( file.spectre )
		{
			descHeight += height
			height = 0
		}
		file.menu.GetChild( name ).SetHeight( height )
	}

	file.menu.GetChild( "LblSkillDesc" ).SetHeight( descHeight )
}

function SurvivalSkills_UpdateSkillInfo( code, techType )
{
	// the tree is drawn (and the buttons given their codes) only once the menu has been opened with a tech type
	if ( code == 0 )
		return

	local skill = file.skillTree[ code ]
	local info = file.skillInfo[ code ]
	local item = SurvivalSkills_GetSkillItem( code )
	local state = SurvivalSkills_GetSkillState( code )

	SurvivalSkills_SetInfoPicture( SurvivalSkills_GetSkillPicture( code ) )
	SurvivalSkills_SetInfoText( "LblSkillName", skill.print_name )

	if ( info.desc == null )
		SurvivalSkills_SetInfoText( "LblSkillDesc", GetItemLongDescription( item ) )
	else if ( item != null )
		SurvivalSkills_SetInfoText( "LblSkillDesc", info.desc, GetItemName( item ) )
	else
		SurvivalSkills_SetInfoText( "LblSkillDesc", info.desc )

	if ( code == file.techTypes[ techType ].skills[0] )
		SurvivalSkills_SetInfoText( "LblSkillCost", "#SURVIVAL_SKILLS_TECH_TYPE", file.techTypes[ techType ].name )
	else if ( state == eSurvivalSkillState.LEARNED )
		SurvivalSkills_SetInfoText( "LblSkillCost", "" )
	else
		SurvivalSkills_SetInfoText( "LblSkillCost", "#SURVIVAL_SKILLS_COST" )

	if ( state == eSurvivalSkillState.NEEDS_SKILL )
		SurvivalSkills_SetInfoText( "LblSkillRequires", "#SURVIVAL_SKILLS_REQUIRES_SKILL", file.skillTree[ skill.precondition_skill ].print_name )
	else if ( state == eSurvivalSkillState.NEEDS_SPENT )
		SurvivalSkills_SetInfoText( "LblSkillRequires", "#SURVIVAL_SKILLS_REQUIRES_SPENT", ( skill.used_skill_point - SurvivalSkills_GetSpentPoints() ).tostring() )
	else
		SurvivalSkills_SetInfoText( "LblSkillRequires", "" )

	switch ( state )
	{
		case eSurvivalSkillState.LEARNED:
			SurvivalSkills_SetInfoText( "LblSkillStatus", "#SURVIVAL_SKILLS_STATUS_LEARNED" )
			break

		case eSurvivalSkillState.AVAILABLE:
			SurvivalSkills_SetInfoText( "LblSkillStatus", "#SURVIVAL_SKILLS_STATUS_AVAILABLE" )
			break

		case eSurvivalSkillState.NO_POINTS:
			SurvivalSkills_SetInfoText( "LblSkillStatus", "#SURVIVAL_SKILLS_STATUS_NO_POINTS" )
			break

		default:
			SurvivalSkills_SetInfoText( "LblSkillStatus", "#SURVIVAL_SKILLS_STATUS_LOCKED" )
			break
	}
}

function SurvivalSkills_UpdateTechTypeInfo( index )
{
	local techType = file.techTypes[ index ]

	SurvivalSkills_SetInfoPicture( SurvivalSkills_GetItemPicture( techType.tactical ) )
	SurvivalSkills_SetInfoText( "LblSkillName", techType.name )
	SurvivalSkills_SetInfoText( "LblSkillDesc", GetItemLongDescription( techType.tactical ) )
	SurvivalSkills_SetInfoText( "LblSkillCost", techType.uses )
	SurvivalSkills_SetInfoText( "LblSkillRequires", file.autoSpend ? "#SURVIVAL_SKILLS_AUTO_ON" : "#SURVIVAL_SKILLS_AUTO_OFF" )
	SurvivalSkills_SetInfoText( "LblSkillStatus", "#SURVIVAL_SKILLS_STATUS_CHOOSE" )
}

function SurvivalSkills_UpdateSpectreAbilityInfo( index )
{
	local ability = file.spectreAbilities[ index ]

	SurvivalSkills_SetInfoPicture( { image = ability.image, wide = false } )
	SurvivalSkills_SetInfoText( "LblSkillName", ability.name )
	SurvivalSkills_SetInfoText( "LblSkillDesc", ability.desc )
	SurvivalSkills_SetInfoText( "LblSkillCost", "" )
	SurvivalSkills_SetInfoText( "LblSkillRequires", "" )
	SurvivalSkills_SetInfoText( "LblSkillStatus", "#SURVIVAL_SPECTRE_STATUS" )
}

function SurvivalSkills_UpdateAutoSpendInfo()
{
	SurvivalSkills_SetInfoPicture( { image = SURVIVAL_SKILLS_AUTO_SPEND_IMAGE, wide = false } )
	SurvivalSkills_SetInfoText( "LblSkillName", "#SURVIVAL_SKILLS_AUTO_NAME" )
	SurvivalSkills_SetInfoText( "LblSkillDesc", "#SURVIVAL_SKILLS_AUTO_DESC" )
	SurvivalSkills_SetInfoText( "LblSkillCost", "" )
	SurvivalSkills_SetInfoText( "LblSkillRequires", file.autoSpend ? "#SURVIVAL_SKILLS_AUTO_ON" : "#SURVIVAL_SKILLS_AUTO_OFF" )
	SurvivalSkills_SetInfoText( "LblSkillStatus", file.autoSpend ? "#SURVIVAL_SKILLS_STATUS_AUTO_TURN_OFF" : "#SURVIVAL_SKILLS_STATUS_AUTO_TURN_ON" )
}
