// Survival: the loot on the ground, client side. The server makes each item a prop_dynamic whose name says what it is
// (_survival_loot.nut). This file marks the items on the HUD, finds the one the player looks at from close by, says under
// the crosshair what use would do with it, and asks the server for it when he presses use (the SurvivalLootPickup
// client command; mp/_gamemode_survival_item.nut has why the engine's own use is not what takes it).
// The loot of a spawn point is marked from any distance, with the distance under its picture: a ring while it cannot be
// taken yet, then a gun in a ring as on the minimap, which is the weapon's own shape from BEACON_ICON_OWN_RANGE, or a
// heart for a life. There are BEACON_ICON_MAX such marks: with more loot out (Kings Canyon has a group of spawn points
// per point of interest) they go to the nearest. A sight or a mod, which is small on the ground, has its picture over
// it from nearby. A weapon on the ground has an outline around it (ShowLootOutline).

const BEACON_ICON_MAX = 12		// one SurvivalItemIcon_N and SurvivalItemDistance_N for each in resource/ui/delta_hud.res
const BEACON_ICON_OWN_RANGE = 1200	// a weapon's own shape is too small to make out from farther away
const NEAR_ICON_MAX = 8			// one SurvivalLootIcon_N for each
const NEAR_ICON_RANGE = 600
const ITEM_ICON_UPDATE_PERIOD = 0.5

const LOOT_OUTLINE_FADE_DISTANCE = 3000	// a weapon's outline is thinner than a pixel from farther away

const LOOT_AIM_RADIUS = 22		// the player looks at an item if his line of sight passes this close to its middle
const LOOT_PROMPT_LINE_MAX = 2	// one SurvivalLootPromptLine_N for each

const SURVIVAL_ITEM_ICON_CLOSED = "HUD/progress_ring"
const SURVIVAL_ITEM_ICON_WEAPON = "HUD/survival_loot_weapon"	// any weapon from afar, and one without a picture of its own
const SURVIVAL_ITEM_ICON_LIFE = "HUD/survival_loot_life"

PrecacheHUDMaterial( SURVIVAL_ITEM_ICON_CLOSED )
PrecacheHUDMaterial( SURVIVAL_ITEM_ICON_WEAPON )
PrecacheHUDMaterial( SURVIVAL_ITEM_ICON_LIFE )

function main()
{
	Globalize( DestroyAllItemIcon )
	Globalize( ServerCallback_SurvivalLootFitted )
	Globalize( ServerCallback_SurvivalRespawnTokenTaken )

	// every loot item this client has
	level.survivalLoot <- []

	// the item that uses each mark, null for a free one
	level.beaconIcons <- array( BEACON_ICON_MAX, null )
	level.nearIcons <- array( NEAR_ICON_MAX, null )

	// set once the local player is a Spectre, see PlayerTeamChanged in cl_gamemode_survival.nut
	level.HideAllItemIcon <- false

	level.lootTarget <- null			// the item the player looks at
	level.lootTargetTakes <- false		// use takes it
	level.lootPromptShown <- ""			// what the prompt says, to change it only when that changes
	level.lootRequest <- null			// the attachment asked for last: { name, weaponName }
	level.lootAttachmentOwners <- {}	// attachment -> a weapon that has it in the menus, for its name and picture

	AddCreateCallback( "prop_dynamic", LootCreated )
	AddDestroyCallback( "prop_dynamic", LootDestroyed )
	RegisterConCommandTriggeredCallback( "+use", LootUsePressed )
	RegisterConCommandTriggeredCallback( "+useAndReload", LootUsePressed )	// a gamepad's

	level.respawnTokenSplash <- null	// the "+1 Respawn Token" popup's labels, made the first time it shows (ShowRespawnTokenSplash)

	thread UpdateItemIconsThink()
	thread LootPromptThink()
}

// A weapon's picture: its own (hud_icon: the anti-titan weapons have one), or else the silhouette made of its picture in
// the menus (GetWeaponDpadIcon in cl_main_hud.nut)
function GetLootWeaponIcon( weaponRef )
{
	local icon = GetWeaponInfoFileKeyField_Global( weaponRef, "hud_icon" )
	if ( icon )
		return icon

	if ( !ItemDefined( weaponRef ) )
		return SURVIVAL_ITEM_ICON_WEAPON

	local image = split( GetItemImage( weaponRef ), "/" )
	return "HUD/dpad_" + image[ image.len() - 1 ]
}

// weaponRef may be a weapon's class (SurvivalLoot_WeaponRef)
function GetLootWeaponName( weaponRef )
{
	weaponRef = SurvivalLoot_WeaponRef( weaponRef )
	return ItemDefined( weaponRef ) ? GetItemName( weaponRef ) : weaponRef
}

// A weapon that has the attachment in the menus, null if none does
function GetLootAttachmentOwner( mod )
{
	if ( mod in level.lootAttachmentOwners )
		return level.lootAttachmentOwners[mod]

	local owner = null
	foreach ( weaponType in [ itemType.PILOT_PRIMARY, itemType.PILOT_SIDEARM, itemType.PILOT_SECONDARY ] )
	{
		foreach ( weaponRef in GetAllRefsOfType( weaponType ) )
		{
			if ( owner == null && SurvivalLoot_Fits( weaponRef, mod ) )
				owner = weaponRef
		}
	}

	level.lootAttachmentOwners[mod] <- owner
	return owner
}

function GetLootIcon( loot )
{
	switch ( loot.kind )
	{
		case SURVIVAL_LOOT_WEAPON:
			return GetLootWeaponIcon( loot.ref )

		case SURVIVAL_LOOT_ATTACHMENT:
			local owner = GetLootAttachmentOwner( loot.ref )
			return owner == null ? SURVIVAL_ITEM_ICON_CLOSED : GetSubitemImage( owner, loot.ref )
	}

	return SURVIVAL_ITEM_ICON_LIFE
}

function LootCreated( ent, isRecreate )
{
	local loot = SurvivalLoot_DecodeName( ent.GetName() )
	if ( loot == null )
		return

	// created again
	if ( ArrayContains( level.survivalLoot, ent ) )
		return

	ent.s.loot <- loot
	ent.s.beaconIcon <- -1
	ent.s.beaconImage <- null	// what its mark shows
	ent.s.nearIcon <- -1
	ent.s.outline <- null
	level.survivalLoot.append( ent )

	thread UpdateItemIconsAfterPlacement()
	if ( loot.flags & SURVIVAL_LOOT_FLAG_OUTLINE )
		thread ShowLootOutline( ent )
}

// A weapon's outline: its outline model around it, with the sight and the muzzle the weapon shows, from when the weapon
// can be seen
function ShowLootOutline( ent )
{
	ent.EndSignal( "OnDestroy" )

	// in the create callback the item is still at the world's origin
	WaitEndFrame()
	local delay = ent.s.loot.openTime - Time()
	if ( delay > 0 )
		wait delay

	if ( level.HideAllItemIcon )
		return

	local weaponRef = ent.s.loot.ref
	local outline = CreateClientSidePropDynamic( ent.GetOrigin(), ent.GetAngles(), SurvivalLoot_GetOutlineModel( weaponRef ) )
	outline.SetFadeDistance( LOOT_OUTLINE_FADE_DISTANCE )
	for ( local i = 1; ; i++ )
	{
		local bodygroup = GetWeaponInfoFileKeyField_Global( weaponRef, "bodygroup" + i + "_name" )
		if ( bodygroup == null )
			break

		local index = ent.FindBodyGroup( bodygroup )
		if ( index >= 0 )
			outline.SetBodygroup( index, ent.GetBodyGroupState( index ) )
	}

	ent.s.outline = outline
}

function HideLootOutline( ent )
{
	if ( IsValid( ent.s.outline ) )
		ent.s.outline.Destroy()
	ent.s.outline = null
}

function LootDestroyed( ent )
{
	if ( !( "loot" in ent.s ) )
		return

	ArrayRemove( level.survivalLoot, ent )
	HideLootOutline( ent )

	if ( ent.s.beaconIcon != -1 )
	{
		level.beaconIcons[ent.s.beaconIcon] = null
		HideBeaconIcon( ent.s.beaconIcon )
	}
	if ( ent.s.nearIcon != -1 )
	{
		level.nearIcons[ent.s.nearIcon] = null
		HideNearIcon( ent.s.nearIcon )
	}
}

// In the create callback the item is still at the world's origin: the marks go to the nearest items once it is placed
function UpdateItemIconsAfterPlacement()
{
	WaitEndFrame()
	UpdateItemIcons()
}

function UpdateItemIconsThink()
{
	for ( ;; )
	{
		wait ITEM_ICON_UPDATE_PERIOD
		UpdateItemIcons()
	}
}

// The marks go to the nearest loot of spawn points, and the pictures to the nearest sights and mods that can be taken
function UpdateItemIcons()
{
	ArrayRemoveInvalid( level.survivalLoot )
	if ( level.HideAllItemIcon )
		return

	local player = GetLocalViewPlayer()
	if ( !IsValid( player ) )
		return

	local origin = player.GetOrigin()
	local now = Time()
	local beacons = []
	local near = []
	foreach ( ent in ArrayClosest( level.survivalLoot, origin ) )
	{
		local loot = ent.s.loot
		if ( loot.flags & SURVIVAL_LOOT_FLAG_BEACON )
		{
			if ( beacons.len() < BEACON_ICON_MAX )
				beacons.append( ent )
		}
		else if ( loot.kind == SURVIVAL_LOOT_ATTACHMENT && now >= loot.openTime && near.len() < NEAR_ICON_MAX && Distance( ent.GetOrigin(), origin ) <= NEAR_ICON_RANGE )
		{
			near.append( ent )
		}
	}

	AssignItemIcons( level.beaconIcons, beacons, "beaconIcon", ShowBeaconIcon, HideBeaconIcon )
	AssignItemIcons( level.nearIcons, near, "nearIcon", ShowNearIcon, HideNearIcon )

	foreach ( ent in beacons )
		UpdateBeaconImage( ent, origin )
}

// A mark's picture, set when it changes
function UpdateBeaconImage( ent, viewOrigin )
{
	local loot = ent.s.loot
	local image
	if ( Time() < loot.openTime )
		image = SURVIVAL_ITEM_ICON_CLOSED
	else if ( loot.kind == SURVIVAL_LOOT_WEAPON && Distance( ent.GetOrigin(), viewOrigin ) > BEACON_ICON_OWN_RANGE )
		image = SURVIVAL_ITEM_ICON_WEAPON
	else
		image = GetLootIcon( loot )

	if ( image == ent.s.beaconImage )
		return
	ent.s.beaconImage = image

	HudElement( "SurvivalItemIcon_" + ent.s.beaconIcon ).SetImage( image )
}

// Frees the icons of the items that are not wanted any more, and gives the free ones to the wanted items without one
function AssignItemIcons( icons, wanted, key, showFunc, hideFunc )
{
	foreach ( index, ent in icons )
	{
		if ( ent == null )
			continue
		if ( IsValid( ent ) && ArrayContains( wanted, ent ) )
			continue

		if ( IsValid( ent ) )
			ent.s[key] = -1
		icons[index] = null
		hideFunc( index )
	}

	foreach ( ent in wanted )
	{
		if ( ent.s[key] != -1 )
			continue

		local freeIndex = null
		foreach ( index, iconEnt in icons )
		{
			if ( iconEnt == null )
			{
				freeIndex = index
				break
			}
		}
		if ( freeIndex == null )
			return

		icons[freeIndex] = ent
		ent.s[key] = freeIndex
		showFunc( ent, freeIndex )
	}
}

// The mark's picture is UpdateBeaconImage's to set
function ShowBeaconIcon( ent, index )
{
	local offset = Vector( 0, 0, 18 )
	ent.s.beaconImage = null

	local worldIcon = HudElement( "SurvivalItemIcon_" + index )
	worldIcon.SetEntity( ent, offset, 0.5, 1.0 )
	worldIcon.SetClampToScreen( CLAMP_RECT )
	worldIcon.SetADSFade( deg_cos( 5 ), deg_cos( 2 ), 0, 1 )
	worldIcon.SetWorldSpaceScale( 1.0, 0.3, 500, 4000 )	// bigger when close
	worldIcon.Show()

	local statusText = HudElement( "SurvivalItemDistance_" + index )
	statusText.SetEntity( ent, offset, 0.5, 0.0 )
	statusText.SetClampToScreen( CLAMP_RECT )
	statusText.SetAutoTextVector( "#HUD_DISTANCE_METERS", HATT_DISTANCE_METERS, ent.GetOrigin() )
	if ( !statusText.IsAutoText() )
		statusText.EnableAutoText()
	statusText.Show()
}

function HideBeaconIcon( index )
{
	HudElement( "SurvivalItemIcon_" + index ).Hide()
	HudElement( "SurvivalItemDistance_" + index ).Hide()
}

function ShowNearIcon( ent, index )
{
	local worldIcon = HudElement( "SurvivalLootIcon_" + index )
	worldIcon.SetImage( GetLootIcon( ent.s.loot ) )
	worldIcon.SetEntity( ent, Vector( 0, 0, 22 ), 0.5, 1.0 )
	worldIcon.SetADSFade( deg_cos( 5 ), deg_cos( 2 ), 0, 1 )
	worldIcon.SetWorldSpaceScale( 1.0, 0.5, 150, NEAR_ICON_RANGE )
	worldIcon.Show()
}

function HideNearIcon( index )
{
	HudElement( "SurvivalLootIcon_" + index ).Hide()
}

function DestroyAllItemIcon()
{
	foreach ( ent in level.survivalLoot )
	{
		if ( IsValid( ent ) )
			HideLootOutline( ent )
	}

	foreach ( index, ent in level.beaconIcons )
	{
		if ( ent == null )
			continue

		if ( IsValid( ent ) )
			ent.s.beaconIcon = -1
		level.beaconIcons[index] = null
		HideBeaconIcon( index )
	}

	foreach ( index, ent in level.nearIcons )
	{
		if ( ent == null )
			continue

		if ( IsValid( ent ) )
			ent.s.nearIcon = -1
		level.nearIcons[index] = null
		HideNearIcon( index )
	}
}

// The item the player looks at from within SURVIVAL_LOOT_USE_RANGE: the one his line of sight passes closest to, if
// nothing is in the way. null for none, and for a player the loot is not for.
function FindLootTarget( player )
{
	if ( level.HideAllItemIcon || !IsValid( player ) || !IsAlive( player ) || player.IsTitan() )
		return null

	if ( player != GetLocalViewPlayer() || player.GetParent() != null )
		return null

	local eye = player.EyePosition()
	local view = player.GetViewVector()
	local now = Time()
	local target = null
	local targetMiss = LOOT_AIM_RADIUS
	foreach ( ent in level.survivalLoot )
	{
		if ( !IsValid( ent ) || now < ent.s.loot.openTime )
			continue

		local toItem = ent.GetWorldSpaceCenter() - eye
		local distance = toItem.Length()
		if ( distance > SURVIVAL_LOOT_USE_RANGE )
			continue

		local along = toItem.Dot( view )
		if ( along <= 0 )
			continue

		local miss = sqrt( max( 0, distance * distance - along * along ) )
		if ( miss < targetMiss )
		{
			target = ent
			targetMiss = miss
		}
	}

	if ( target != null && TraceLineSimple( eye, target.GetWorldSpaceCenter() + Vector( 0, 0, 2 ), player ) < 0.97 )
		return null

	return target
}

// What the prompt says of an item: { title, lines, takes }. The title and each line are a string and what goes in its
// %s1 and %s2. takes: use takes the item; if not, the last line says why.
function GetLootPrompt( player, loot )
{
	local prompt = { title = null, lines = [], takes = true }

	switch ( loot.kind )
	{
		case SURVIVAL_LOOT_WEAPON:
		{
			prompt.title = [ "#SURVIVAL_ITEM_PROMPT_" + loot.ref ]

			if ( loot.mods.len() == 1 )
				prompt.lines.append( [ "#SURVIVAL_LOOT_WITH_1", GetSubitemName( loot.ref, loot.mods[0] ) ] )
			else if ( loot.mods.len() > 1 )
				prompt.lines.append( [ "#SURVIVAL_LOOT_WITH_2", GetSubitemName( loot.ref, loot.mods[0] ), GetSubitemName( loot.ref, loot.mods[1] ) ] )

			local replaced = SurvivalLoot_ReplacedWeapon( player )
			if ( replaced != null )
				prompt.lines.append( [ "#SURVIVAL_LOOT_REPLACES", GetLootWeaponName( replaced.GetClassname() ) ] )
			break
		}
		case SURVIVAL_LOOT_ATTACHMENT:
		{
			local weapon = SurvivalLoot_WeaponForAttachment( player, loot.ref )
			if ( weapon == null )
			{
				local owner = GetLootAttachmentOwner( loot.ref )
				prompt.title = [ owner == null ? loot.ref : GetSubitemName( owner, loot.ref ) ]
				prompt.lines.append( [ SurvivalLoot_HasAttachment( player, loot.ref ) ? "#SURVIVAL_LOOT_HAVE" : "#SURVIVAL_LOOT_FITS_NONE" ] )
				prompt.takes = false
				break
			}

			local weaponRef = SurvivalLoot_WeaponRef( weapon.GetClassname() )
			prompt.title = [ "#SURVIVAL_LOOT_PROMPT", GetSubitemName( weaponRef, loot.ref ) ]
			prompt.lines.append( [ "#SURVIVAL_LOOT_FITS", GetLootWeaponName( weaponRef ) ] )

			local replaced = SurvivalLoot_ReplacedAttachment( weapon, loot.ref )
			if ( replaced != null )
				prompt.lines.append( [ "#SURVIVAL_LOOT_REPLACES", GetSubitemName( weaponRef, replaced ) ] )
			break
		}
		case SURVIVAL_LOOT_LIFE:
		{
			prompt.title = [ "#SURVIVAL_ITEM_PROMPT_LIFE" ]
			break
		}
	}

	return prompt
}

function SetLootLabelText( label, text )
{
	switch ( text.len() )
	{
		case 1:
			label.SetText( text[0] )
			break
		case 2:
			label.SetText( text[0], text[1] )
			break
		case 3:
			label.SetText( text[0], text[1], text[2] )
			break
	}
}

function LootPromptThink()
{
	// the HUD does not have its elements yet when this starts: they are looked up for the first prompt
	local title = null
	local lines = []

	for ( ;; )
	{
		wait 0

		local player = GetLocalClientPlayer()
		local target = FindLootTarget( player )
		local prompt = target == null ? null : GetLootPrompt( player, target.s.loot )
		level.lootTarget = target
		level.lootTargetTakes = prompt != null && prompt.takes

		// the prompt changes with the item, and with the weapons the player has and holds
		local shown = ""
		if ( prompt != null )
		{
			foreach ( text in prompt.title )
				shown += text + " "
			foreach ( line in prompt.lines )
			{
				foreach ( text in line )
					shown += text + " "
			}
		}
		if ( shown == level.lootPromptShown )
			continue
		level.lootPromptShown = shown

		if ( title == null )
		{
			title = HudElement( "SurvivalLootPrompt" )
			title.EnableKeyBindingIcons()
			for ( local i = 0; i < LOOT_PROMPT_LINE_MAX; i++ )
				lines.append( HudElement( "SurvivalLootPromptLine_" + i ) )
		}

		if ( prompt == null )
		{
			title.Hide()
			foreach ( line in lines )
				line.Hide()
			continue
		}

		SetLootLabelText( title, prompt.title )
		title.Show()
		foreach ( index, line in lines )
		{
			if ( index >= prompt.lines.len() )
			{
				line.Hide()
				continue
			}

			SetLootLabelText( line, prompt.lines[index] )
			if ( !prompt.takes && index == prompt.lines.len() - 1 )
				line.SetColor( 255, 130, 100, 255 )
			else
				line.SetColor( 210, 210, 210, 255 )
			line.Show()
		}
	}
}

function LootUsePressed( player )
{
	local target = level.lootTarget
	if ( !IsValid( target ) || !level.lootTargetTakes )
		return

	local loot = target.s.loot
	level.lootRequest = null
	if ( loot.kind == SURVIVAL_LOOT_ATTACHMENT )
	{
		local weapon = SurvivalLoot_WeaponForAttachment( player, loot.ref )
		if ( weapon == null )
			return

		local weaponRef = SurvivalLoot_WeaponRef( weapon.GetClassname() )
		level.lootRequest = { name = GetSubitemName( weaponRef, loot.ref ), weaponName = GetLootWeaponName( weaponRef ) }
	}

	player.ClientCommand( "SurvivalLootPickup " + target.GetEntIndex() )
}

// The server put the attachment this client asked for on the weapon: a splash like the XP ones, the weapon it went on and
// beside it the attachment
function ServerCallback_SurvivalLootFitted()
{
	if ( level.lootRequest == null )
		return

	ShowTextSplash( "#SURVIVAL_LOOT_FITTED", level.lootRequest.weaponName, level.lootRequest.name )
	level.lootRequest = null
}

// The local player took a respawn token for his team
function ServerCallback_SurvivalRespawnTokenTaken()
{
	thread ShowRespawnTokenSplash()
}

// "+1 Respawn Token" in the middle of the screen just above the XP splashes, in the Rank Chip's green, shown and faded as
// they are
function ShowRespawnTokenSplash()
{
	if ( IsWatchingKillReplay() )
		return

	if ( level.respawnTokenSplash == null )
		level.respawnTokenSplash = { text = HudElement( "SurvivalLifeSplash" ), glow = HudElement( "SurvivalLifeSplashGlow" ), shownAt = 0 }

	local splash = level.respawnTokenSplash
	local shownAt = Time()
	splash.shownAt = shownAt

	// full alpha again after the last one faded out
	local main = StringToColors( RANKED_SPLASH_COLORS_MAIN_STRING )
	local glow = StringToColors( RANKED_SPLASH_COLORS_GLOW_STRING )
	splash.text.SetColor( main.r, main.g, main.b, 255 )
	splash.glow.SetColor( glow.r, glow.g, glow.b, 255 )
	foreach ( label in [ splash.text, splash.glow ] )
	{
		label.SetText( "#SURVIVAL_LOOT_LIFE_SPLASH" )
		label.Show()
	}
	EmitSoundOnEntity( GetLocalViewPlayer(), "PlayerUI.SplashTextDisplay" )

	wait SPLASH_DURATION - SPLASH_FADE_OUT_DURATION
	if ( splash.shownAt != shownAt )	// taken again meanwhile: that one shows now
		return

	foreach ( label in [ splash.text, splash.glow ] )
		label.FadeOverTime( 0, SPLASH_FADE_OUT_DURATION )

	wait SPLASH_FADE_OUT_DURATION
	if ( splash.shownAt != shownAt )
		return

	foreach ( label in [ splash.text, splash.glow ] )
		label.Hide()
}
