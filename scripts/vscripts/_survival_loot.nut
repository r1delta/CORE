// Survival: what the server (mp/_gamemode_survival_item.nut) and the client (client/cl_gamemode_survival_item.nut) both
// have to know of the loot on the ground. The client works out by itself what taking an item would do, to say so in its
// prompt, with the functions the server then does it with.
//
// A loot item is a prop_dynamic that nothing collides with. Its name tells the client what it is:
//     survival_loot <kind> <ref> <mods> <flags> <open time>
// kind: SURVIVAL_LOOT_WEAPON, _ATTACHMENT or _LIFE. ref: the weapon's class name, the attachment's mod name ("hcog"), or
// "LIFE". mods: the attachments on a weapon, comma separated, "-" for none. flags: SURVIVAL_LOOT_FLAG_*. open time: the
// Time() from which it can be seen and taken.
// An attachment is a sight or a mod of a weapon in the menus (the subitems of _items.nut). A weapon holds one sight and
// one mod.

const SURVIVAL_LOOT_NAME = "survival_loot"
const SURVIVAL_LOOT_WEAPON = "w"
const SURVIVAL_LOOT_ATTACHMENT = "a"
const SURVIVAL_LOOT_LIFE = "l"

const SURVIVAL_LOOT_FLAG_BEACON = 1		// the loot of a spawn point: on the minimap, and marked from afar on the HUD
const SURVIVAL_LOOT_FLAG_DELAYED = 2	// cannot be seen or taken for SURVIVAL_ITEM_ENABLE_DELAY seconds after it is made (the server's business)
const SURVIVAL_LOOT_FLAG_OUTLINE = 4	// a weapon with an outline model (SurvivalLoot_GetOutlineModel), which the client puts around it

const SURVIVAL_LOOT_USE_RANGE = 120		// from the player's eyes to the item

const SURVIVAL_SPAWN_PISTOL = "mp_weapon_semipistol"	// the Hammond P2011 every survivor spawns with (CustomPilotPreset)

// The anti-Titan weapons a player takes from the ground are given as these weapons (scripts/weapons/mp_weapon_survival_*):
// the same weapons in one of the two weapon slots, so that a player's two guns can be any two, and the weapon switch
// goes between them. Everything else knows them by the weapon they are (SurvivalLoot_WeaponRef).
SURVIVAL_WEAPON_CLASSES <- {
	mp_weapon_mgl = "mp_weapon_survival_mgl",
	mp_weapon_smr = "mp_weapon_survival_smr",
	mp_weapon_defender = "mp_weapon_survival_defender"
}
SURVIVAL_WEAPON_REFS <- {}
foreach ( weaponRef, weaponClass in SURVIVAL_WEAPON_CLASSES )
	SURVIVAL_WEAPON_REFS[ weaponClass ] <- weaponRef

// The class a weapon is given as
function SurvivalLoot_WeaponClass( weaponRef )
{
	return weaponRef in SURVIVAL_WEAPON_CLASSES ? SURVIVAL_WEAPON_CLASSES[ weaponRef ] : weaponRef
}

// The weapon a weapon's class is: its menu item, the loot it leaves, its name and its damage source
function SurvivalLoot_WeaponRef( weaponClass )
{
	return weaponClass in SURVIVAL_WEAPON_REFS ? SURVIVAL_WEAPON_REFS[ weaponClass ] : weaponClass
}

// The outline of a weapon on the ground: a hull around the weapon, with the bodygroups of the weapon's own model
// (tools/port-work/survival/loot_models.py makes one for each weapon of level.lootOutlineWeapons)
function SurvivalLoot_GetOutlineModel( weaponRef )
{
	return "models/survival/outline/" + weaponRef + ".mdl"
}

function SurvivalLoot_EncodeName( kind, ref, mods, flags, openTime )
{
	local modNames = "-"
	foreach ( index, mod in mods )
		modNames = index == 0 ? mod : modNames + "," + mod

	return SURVIVAL_LOOT_NAME + " " + kind + " " + ref + " " + modNames + " " + flags + " " + format( "%.1f", openTime )
}

// { kind, ref, mods, flags, openTime } of a loot item's name, null for any other name
function SurvivalLoot_DecodeName( name )
{
	if ( name.find( SURVIVAL_LOOT_NAME + " " ) != 0 )
		return null

	local parts = split( name, " " )
	if ( parts.len() != 6 )
		return null

	return { kind = parts[1], ref = parts[2], mods = parts[3] == "-" ? [] : split( parts[3], "," ), flags = parts[4].tointeger(), openTime = parts[5].tofloat() }
}

// Whether the mod is a sight or a mod the weapon has in the menus. weaponRef may be a weapon's class.
function SurvivalLoot_Fits( weaponRef, mod )
{
	weaponRef = SurvivalLoot_WeaponRef( weaponRef )
	return ItemDefined( weaponRef ) && "subitems" in GetItemData( weaponRef ) && SubitemDefined( weaponRef, mod )
}

function SurvivalLoot_IsSight( weaponRef, mod )
{
	return GetSubitemType( SurvivalLoot_WeaponRef( weaponRef ), mod ) == itemType.PILOT_PRIMARY_ATTACHMENT
}

// The attachments on a weapon. Its other mods are a Survival skill's, which stay with the player.
function SurvivalLoot_GetAttachments( weapon )
{
	local weaponRef = weapon.GetClassname()
	local attachments = []
	foreach ( mod in weapon.GetMods() )
	{
		if ( SurvivalLoot_Fits( weaponRef, mod ) )
			attachments.append( mod )
	}
	return attachments
}

// The weapon an attachment taken from the ground goes on: the one in the player's hands if it takes the attachment and
// does not have it, then his other ones. null if none does.
function SurvivalLoot_WeaponForAttachment( player, mod )
{
	local weapons = player.GetMainWeapons()
	local active = player.GetActiveWeapon()
	if ( active != null && ArrayContains( weapons, active ) )
	{
		ArrayRemove( weapons, active )
		weapons.insert( 0, active )
	}

	foreach ( weapon in weapons )
	{
		if ( SurvivalLoot_Fits( weapon.GetClassname(), mod ) && !weapon.HasMod( mod ) )
			return weapon
	}
	return null
}

// Whether a weapon of the player has the attachment on it
function SurvivalLoot_HasAttachment( player, mod )
{
	foreach ( weapon in player.GetMainWeapons() )
	{
		if ( SurvivalLoot_Fits( weapon.GetClassname(), mod ) && weapon.HasMod( mod ) )
			return true
	}
	return false
}

// The attachment on the weapon that another one takes the place of, its sight for a sight and its mod for a mod. null if
// the weapon has none of that kind.
function SurvivalLoot_ReplacedAttachment( weapon, mod )
{
	local weaponRef = weapon.GetClassname()
	local isSight = SurvivalLoot_IsSight( weaponRef, mod )
	foreach ( attachment in SurvivalLoot_GetAttachments( weapon ) )
	{
		if ( SurvivalLoot_IsSight( weaponRef, attachment ) == isSight )
			return attachment
	}
	return null
}

// The weapon of the player that a weapon taken from the ground takes the place of. A player has two guns, any two (an
// anti-Titan weapon is given in a regular weapon slot, SurvivalLoot_WeaponClass): with one gun he keeps it; with two,
// the Hammond he spawned with goes first, then the one in his hands.
function SurvivalLoot_ReplacedWeapon( player )
{
	local weapons = player.GetMainWeapons()
	if ( weapons.len() < 2 )
		return null

	foreach ( weapon in weapons )
	{
		if ( weapon.GetClassname() == SURVIVAL_SPAWN_PISTOL )
			return weapon
	}

	local active = player.GetActiveWeapon()
	if ( active != null && ArrayContains( weapons, active ) )
		return active

	return weapons[0]
}

function SurvivalLoot_IsPrimaryWeapon( weaponRef )
{
	weaponRef = SurvivalLoot_WeaponRef( weaponRef )
	return ItemDefined( weaponRef ) && GetItemType( weaponRef ) == itemType.PILOT_PRIMARY
}
