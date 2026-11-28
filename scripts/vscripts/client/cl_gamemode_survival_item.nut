// Survival: world icons for the item crates. The server makes each crate a prop_dynamic named SURVIVAL_ITEM_NAME (a weapon) or
// SURVIVAL_LIFE_ITEM_NAME (a life). A crate shows a ring while it is not open yet, then a blue icon for a weapon or an orange one
// for a life, with the distance to it under the icon. There are WORLD_ICON_MAX icons: with more crates out (Kings Canyon has a
// crate group per point of interest) they go to the crates nearest the player, every ITEM_ICON_UPDATE_PERIOD seconds.

const SURVIVAL_ITEM_NAME = "survival_item"
const SURVIVAL_LIFE_ITEM_NAME = "survival_life_item"

const WORLD_ICON_MAX = 12	// one SurvivalItemIcon_N and SurvivalItemDistance_N for each in resource/ui/delta_hud.res
const ITEM_ICON_UPDATE_PERIOD = 1.0

const SURVIVAL_ITEM_ICON_CLOSED = "HUD/progress_ring"
const SURVIVAL_ITEM_ICON_WEAPON = "HUD/capture_point_status_round_blue_a"
const SURVIVAL_ITEM_ICON_LIFE = "HUD/capture_point_status_round_orange_a"

PrecacheHUDMaterial( SURVIVAL_ITEM_ICON_CLOSED )
PrecacheHUDMaterial( SURVIVAL_ITEM_ICON_WEAPON )
PrecacheHUDMaterial( SURVIVAL_ITEM_ICON_LIFE )

function main()
{
	Globalize( DestroyAllItemIcon )

	// the crate that uses each world icon, null for a free one
	level.items <- []
	for ( local i = 0; i < WORLD_ICON_MAX; i++ )
		level.items.append( null )

	// every crate this client has
	level.survivalCrates <- []

	// set once the local player is a Spectre, see PlayerTeamChanged in cl_gamemode_survival.nut
	level.HideAllItemIcon <- false

	AddCreateCallback( "prop_dynamic", ItemSpawn )
	AddDestroyCallback( "prop_dynamic", ItemDestroy )

	thread UpdateItemIconsThink()
}

function IsSurvivalItem( ent )
{
	local name = ent.GetName()
	return name == SURVIVAL_ITEM_NAME || name == SURVIVAL_LIFE_ITEM_NAME
}

function ItemSpawn( ent, isRecreate )
{
	if ( !IsSurvivalItem( ent ) )
		return

	// created again
	if ( ArrayContains( level.survivalCrates, ent ) )
		return

	ent.s.survivalItemIndex <- -1
	ent.s.survivalItemOpenTime <- Time() + SURVIVAL_ITEM_ENABLE_DELAY	// the crate opens this long after the server made it
	level.survivalCrates.append( ent )

	thread UpdateItemIconsAfterPlacement()
}

// In the create callback the crate is still at the world's origin: the icons go to the nearest crates once it is placed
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

// The icons go to the WORLD_ICON_MAX crates nearest the player
function UpdateItemIcons()
{
	ArrayRemoveInvalid( level.survivalCrates )
	if ( level.HideAllItemIcon )
		return

	local wanted = level.survivalCrates
	if ( wanted.len() > WORLD_ICON_MAX )
	{
		local player = GetLocalViewPlayer()
		if ( !IsValid( player ) )
			return
		wanted = ArrayClosest( wanted, player.GetOrigin() ).slice( 0, WORLD_ICON_MAX )
	}

	foreach ( index, ent in level.items )
	{
		if ( ent == null )
			continue
		if ( IsValid( ent ) && ArrayContains( wanted, ent ) )
			continue

		if ( IsValid( ent ) )
			ent.s.survivalItemIndex = -1
		HideItemIcon( index )
	}

	foreach ( ent in wanted )
	{
		if ( ent.s.survivalItemIndex != -1 )
			continue

		local freeIndex = null
		foreach ( index, iconEnt in level.items )
		{
			if ( iconEnt == null )
			{
				freeIndex = index
				break
			}
		}
		if ( freeIndex == null )
			return
		ShowItemIcon( ent, freeIndex )
	}
}

function ShowItemIcon( ent, index )
{
	level.items[index] = ent
	ent.s.survivalItemIndex = index

	local offset = Vector( 0, 0, 95 )
	local isOpen = Time() >= ent.s.survivalItemOpenTime
	local isLifeItem = ent.GetName() == SURVIVAL_LIFE_ITEM_NAME

	local worldIcon = HudElement( "SurvivalItemIcon_" + index )
	worldIcon.SetImage( isOpen ? ( isLifeItem ? SURVIVAL_ITEM_ICON_LIFE : SURVIVAL_ITEM_ICON_WEAPON ) : SURVIVAL_ITEM_ICON_CLOSED )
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

	if ( !isOpen )
		thread ChangeItemIcon( ent, index, isLifeItem )
}

// The crate opens SURVIVAL_ITEM_ENABLE_DELAY seconds after the server made it
function ChangeItemIcon( ent, index, IsLifeItem )
{
	ent.EndSignal( "OnDestroy" )

	wait ent.s.survivalItemOpenTime - Time()

	// the icon was taken away, and may mark another crate by now
	if ( ent.s.survivalItemIndex != index )
		return

	HudElement( "SurvivalItemIcon_" + index ).SetImage( IsLifeItem ? SURVIVAL_ITEM_ICON_LIFE : SURVIVAL_ITEM_ICON_WEAPON )
}

function ItemDestroy( ent )
{
	if ( !( "survivalItemIndex" in ent.s ) )
		return

	ArrayRemove( level.survivalCrates, ent )

	if ( ent.s.survivalItemIndex == -1 )
		return

	HideItemIcon( ent.s.survivalItemIndex )
	ent.s.survivalItemIndex = -1
}

function HideItemIcon( index )
{
	level.items[index] = null
	HudElement( "SurvivalItemIcon_" + index ).Hide()
	HudElement( "SurvivalItemDistance_" + index ).Hide()
}

function DestroyAllItemIcon()
{
	foreach ( index, ent in level.items )
	{
		if ( ent == null )
			continue

		if ( IsValid( ent ) )
			ent.s.survivalItemIndex = -1

		HideItemIcon( index )
	}
}
