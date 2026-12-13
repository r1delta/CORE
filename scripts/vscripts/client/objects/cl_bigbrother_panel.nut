// The panel of a bomb site in Defuse (prop_bigbrother_panel), client side: its three screens, the light on it in the
// colour of its team as the local player sees it, the data knife in the hacker's hand, and on a map that has them (Nest)
// the effects around a site with a bomb planted. The server asks for a refresh when a panel changes hands
// (ServerCallback_BBPanelRefresh).

function main()
{
	PrecacheParticleSystem( "panel_light_blue" )
	PrecacheParticleSystem( "panel_light_red" )

	RegisterSignal( "StopHackedEffect" )

	Globalize( ServerCallback_BBPanelRefresh )
	Globalize( ServerCallback_BBPanelHud_Visible )
	Globalize( BBPanelRefresh )

	AddCreateCallback( "prop_bigbrother_panel", CreateCallback_BBPanel )
	AddDestroyCallback( "prop_bigbrother_panel", DestroyCallback_BBPanel )
}

function ServerCallback_BBPanelRefresh( panelEHandle )
{
	local panel = GetEntityFromEncodedEHandle( panelEHandle )
	if ( !IsValid( panel ) )
		return

	BBPanelRefresh( panel )
}

// Turns the panel's main screen off (as the bomb goes off) or back on.
function ServerCallback_BBPanelHud_Visible( panelEHandle, visible )
{
	local panel = GetEntityFromEncodedEHandle( panelEHandle )
	if ( !IsValid( panel ) )
		return

	if ( !( "HudVGUI" in panel.s ) || panel.s.HudVGUI == null || !( "bg" in panel.s.HudVGUI.s ) )
		return

	if ( visible )
		panel.s.HudVGUI.s.bg.Show()
	else
		panel.s.HudVGUI.s.bg.Hide()
}

function CreateCallback_BBPanel( panel, isRecreate )
{
	if ( panel.GetModelName() != MODEL_BIGBROTHER_PANEL )
		return

	BBPanelInit( panel )
	Create_Display( panel )

	BBPanelRefresh( panel )
}

function DestroyCallback_BBPanel( panel )
{
	if ( !( "HudVGUIs" in panel.s ) )
		return

	foreach ( index, screen in panel.s.HudVGUIs )
	{
		if ( screen )
			screen.Destroy()
		panel.s.HudVGUIs[ index ] = null
	}
	panel.s.HudVGUI = null

	if ( "AllStopBigbrotherPanelFx" in getroottable() )
		AllStopBigbrotherPanelFx()
}

function BBPanelInit( panel )
{
	panel.s.initiated <- true
	panel.s.HudVGUI <- null				// the main screen
	panel.s.HudVGUIs <- [ null, null, null ]	// the main screen and the two that light up with a bomb planted
	panel.s.particleEffect <- null
	panel.s.particleFlashingBlueToPlayer <- false

	AddClientEventHandling( panel )

	AddAnimEvent( panel, "create_dataknife", CreateFirstPersonDataKnife )
	AddAnimEvent( panel, "knife_popout", KnifePopsOut )

	panel.useFunction = ControlPanel_CanUseFunction
}

function KnifePopsOut( panel )
{
	local player = GetLocalViewPlayer()

	// are we parented to this panel?
	if ( panel != player.GetParent() )
		return

	if ( "knife" in player.s )
		player.s.knife.Anim_Play( "data_knife_console_leech_start" )
}

function CreateFirstPersonDataKnife( panel )
{
	local player = GetLocalViewPlayer()

	// are we parented to this panel?
	if ( panel != player.GetParent() )
		return

	thread PlayerGetsKnifeUntilLosesParent( player, panel )
}

function PlayerGetsKnifeUntilLosesParent( player, panel )
{
	local viewModel = player.GetFirstPersonProxy()  //JFS: Defensive fix for player not having view models sometimes
	if ( !IsValid( viewModel ) )
		return
	if ( !EntHasModelSet( viewModel ) )
		return

	if ( !( "knife" in player.s ) )
		player.s.knife <- null

	local knife = CreatePropDynamic( DATA_KNIFE_MODEL, Vector(0,0,0), Vector(0,0,0) )
	knife.SetParent( viewModel, "propgun", false, 0.0 )

	OnThreadEnd(
		function () : ( player, knife )
		{
			if ( ( "knife" in player.s ) && player.s.knife == knife ) //JFS, Defensive check for knife. For some reason sometimes it disappears. See bug 60141
				delete player.s.knife
			// knife can be destroyed first by replay
			if ( IsValid( knife ) )
				knife.Destroy()
		}
	)

	player.s.knife = knife

	player.EndSignal( "OnDeath" )
	player.EndSignal( "OnDestroy" )

	knife.Anim_Play( "data_knife_console_leech_end" )

	for ( ;; )
	{
		if ( player.GetParent() != panel )
			break
		wait 0
	}
}

function BBPanelRefresh( panel )
{
	if ( !IsValid( panel ) || !( "initiated" in panel.s ) )
		return

	if ( panel.s.HudVGUI == null )
		return

	UpdatePanelScreens( panel )
	UpdateGlowEffect( panel )
	UpdateHackedEffect( panel )
}

// The screens are the vgui screens bigbrother_panel_generic_screen, ..._screen2 and ..._screen3 (scripts/vgui_screens.txt),
// on the panel model's attachments PANEL_SCREEN, PANEL_SCREEN2 and PANEL_SCREEN3.
function Create_Display( panel )
{
	foreach ( index, attachment in [ "PANEL_SCREEN", "PANEL_SCREEN2", "PANEL_SCREEN3" ] )
	{
		if ( panel.s.HudVGUIs[ index ] )
			panel.s.HudVGUIs[ index ].Destroy()

		local bottomLeftID = panel.LookupAttachment( attachment + "_BL" )
		local topRightID = panel.LookupAttachment( attachment + "_TR" )

		local size = ComputeSizeForAttachments( panel, bottomLeftID, topRightID, false )

		local origin = panel.GetAttachmentOrigin( bottomLeftID )
		local angles = panel.GetAttachmentAngles( bottomLeftID )

		// push the origin "out" slightly, since the tags are coplanar with the geo
		origin += angles.AnglesToUp() * 0.05

		local resfile = "bigbrother_panel_generic_screen" + ( index == 0 ? "" : ( index + 1 ).tostring() )
		local screen = CreateClientsideVGuiScreen( resfile, VGUI_SCREEN_PASS_WORLD, origin, angles, size[0], size[1] )
		screen.s.panel <- screen.GetPanel()
		screen.SetParent( panel, attachment + "_BL" )
		screen.s.bg <- HudElement( "Background", screen.s.panel )

		panel.s.HudVGUIs[ index ] = screen
	}

	panel.s.HudVGUI = panel.s.HudVGUIs[ 0 ]
}

// The main screen shows the panel as active with a bomb planted at it, and the two other screens light up.
function UpdatePanelScreens( panel )
{
	local planted = panel.GetTeam() == level.nv.attackingTeam

	panel.s.HudVGUI.s.bg.SetImage( planted ? "HUD/control_panel/console_e_active/console_e_active" : "HUD/control_panel/console_disabled/console_disabled" )

	for ( local index = 1; index < panel.s.HudVGUIs.len(); index++ )
	{
		if ( planted )
			panel.s.HudVGUIs[ index ].Show()
		else
			panel.s.HudVGUIs[ index ].Hide()
	}
}

function UpdateGlowEffect( panel )
{
	local playerSameTeamAsPanel = ( GetLocalViewPlayer().GetTeam() == panel.GetTeam() )

	if ( panel.s.particleEffect != null )
	{
		// Return if don't need to update panel particle effect
		if ( playerSameTeamAsPanel == panel.s.particleFlashingBlueToPlayer )
			return

		// We need to change the effect of the panel now, so stop existing one
		if ( EffectDoesExist( panel.s.particleEffect ) )
			EffectStop( panel.s.particleEffect, true, false )
	}

	local tagID = panel.LookupAttachment( "glow1" )
	local fxID = GetParticleSystemIndex( playerSameTeamAsPanel ? "panel_light_blue" : "panel_light_red" )

	panel.s.particleEffect = PlayFXOnTag( panel, fxID, tagID )
	panel.s.particleFlashingBlueToPlayer = playerSameTeamAsPanel
}

// Nest has effects around each site for a planted bomb, in client/levels/cl_mp_nest2_fx.nut. No other map has any.
function UpdateHackedEffect( panel )
{
	if ( !( "PlayHackedEffect_A" in getroottable() ) )
		return

	if ( panel.GetTeam() == level.nv.attackingTeam )
	{
		if ( panel.GetName() == "bb_panel_a" )
			thread PlayHackedEffect_A( panel )
		else if ( panel.GetName() == "bb_panel_b" )
			thread PlayHackedEffect_B( panel )
	}
	else
	{
		RefreshBigbrotherPanelFx()
		panel.Signal( "StopHackedEffect" )
	}
}
