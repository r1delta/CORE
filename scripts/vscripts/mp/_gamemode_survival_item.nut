// Survival: the loot. A weapon lies on the ground as the weapon itself, with the sight and the mod it has on it, and
// sights and mods lie beside some of the weapons. A survivor takes an item by looking at it from close by and pressing
// use. The client finds the item he looks at and asks for it (client/cl_gamemode_survival_item.nut, the
// SurvivalLootPickup client command): the engine's own use only finds a solid entity under the crosshair, which a gun
// lying flat hardly is. A weapon he takes leaves the one it replaces on the ground in its place, and so does a sight or
// a mod. _survival_loot.nut has what is replaced by what, for the client too.
// A weapon is at one of 24 spawn points of the map, which make four groups of six. Three weapons are out at a time, each
// in a group of its own. Another kind of loot, at one of 12 other points, gives the team a respawn token (the life crate
// points and the life items of the code), until the closing ring is the last circle. The loot of a spawn point cannot
// be seen or taken for SURVIVAL_ITEM_ENABLE_DELAY seconds, is taken by the first survivor who asks, and goes away by
// itself after a minute.
// A map that lists its points of interest with crate points (level.mapPointsOfInterest: Kings Canyon) has a group per point
// of interest instead, each with as many weapons out as teams start there (startTeams), and a respawn token out for every
// SURVIVAL_ITEM_LIFE_PLAYERS_PER_CRATE players in the match, at the points of interest's life crate points. Loot is
// only put inside the closing ring (mp/_survival_ring.nut), so less is out while it holds fewer points of interest.
// (The spawn points are still called crate points: the loot was a crate once.)

level.items 				<- {}		// spawn point index -> the weapon lying there, null for a free point
level.itemList				<- {}		// the weapons a spawn point can have
level.itemSpawnPoints		<- {}
level.itemSpawnGroup		<- {}		// group index -> spawn point indexes
level.itemGroupCapacity		<- {}		// group index -> how many weapons it has out at most
level.itemSpawnMax			<- 0		// weapons out at a time, set with the groups
level.itemUsingGroup		<- []		// the group of each weapon out

level.lifeItemsOut 			<- []		// the respawn tokens out
level.itemLifePoints		<- {}
level.survivalTitanSkillLearned <- false	// a player has learned the Titanfall skill: SurvivalItem_PickItemIndex

level.lootAttachmentPool	<- []		// the sights and mods that lie beside weapons, see InitItemList

const SURVIVAL_ITEM_LIST_MAX = 12
const SURVIVAL_ITEM_TITAN_WEAPON_WEIGHT = 3	// after the first Titanfall skill a spawn point has a Charge Rifle or a Sidewinder this much more often
const SURVIVAL_ITEM_SPAWN_POINT_MAX = 24
const SURVIVAL_ITEM_SPAWN_GROUP_MAX = 4
const SURVIVAL_ITEM_SPAWN_GROUP_ELEMENT = 6
const SURVIVAL_ITEM_SPAWN_MAX = 3			// weapons out at a time
const SURVIVAL_ITEM_SPAWN_DELAY = 60
const SURVIVAL_ITEM_DESTROY_TIME = 60

const SURVIVAL_ITEM_LIFE_POINT_MAX = 12
const SURVIVAL_ITEM_LIFE_DELAY = 90
const SURVIVAL_ITEM_LIFE_DESTROY_TIME = 100
const SURVIVAL_ITEM_LIFE_PLAYERS_PER_CRATE = 16	// a map with points of interest: a life out for each of these players in the match

const SURVIVAL_LOOT_SIGHT_CHANCE = 0.35		// how often a weapon of a spawn point has a sight on it
const SURVIVAL_LOOT_MOD_CHANCE = 0.35		// and a mod
const SURVIVAL_LOOT_BESIDE_RADIUS = 34		// the sights and mods beside a weapon lie this far from it
const SURVIVAL_LOOT_DROP_TIME = 60			// what a player left for what he took lies this long
const SURVIVAL_LOOT_USE_SLACK = 64			// the player may have moved this far since his client asked for an item

const SURVIVAL_LOOT_WEAPON_LIFT = 2.5		// a weapon lies on its side this far above the ground: half of its width
const SURVIVAL_LOOT_MODEL_CASE = "models/survival/loot_case.mdl"	// a mod with nothing to show
const SURVIVAL_LOOT_MODEL_LIFE = "models/survival/loot_life.mdl"
const SURVIVAL_LOOT_MINIMAP_WEAPON = "vgui/HUD/survival_loot_weapon"
const SURVIVAL_LOOT_MINIMAP_LIFE = "vgui/HUD/survival_loot_life"

// The sights and the suppressor as models of their own (tools/port-work/survival/loot_models.py makes them of the stock
// weapon models). Any other attachment is a SURVIVAL_LOOT_MODEL_CASE.
level.lootAttachmentModels <- {
	hcog = "models/survival/loot_hcog.mdl",
	holosight = "models/survival/loot_holosight.mdl",
	aog = "models/survival/loot_aog.mdl",
	scope_4x = "models/survival/loot_scope.mdl",
	silencer = "models/survival/loot_silencer.mdl"
}

// The weapons with an outline model (SurvivalLoot_GetOutlineModel): the ones that can lie on the ground, which are the
// loot of the spawn points (InitItemList) and the Hammond
level.lootOutlineWeapons <- [
	SURVIVAL_SPAWN_PISTOL,
	"mp_weapon_rspn101",
	"mp_weapon_r97",
	"mp_weapon_shotgun",
	"mp_weapon_dmr",
	"mp_weapon_g2",
	"mp_weapon_lmg",
	"mp_weapon_car",
	"mp_weapon_hemlok",
	"mp_weapon_sr_valkyrie",
	"mp_weapon_mgl",
	"mp_weapon_smr",
	"mp_weapon_defender"
]

// The sights a weapon has without one being put on it: no loot
level.lootDefaultSights <- { iron_sights = true, scope_6x = true }

// The mods of the Hammond every survivor spawns with (CustomPilotPreset), which it keeps when it is taken off the ground
level.survivalPistolMods <- [ "ammo_max" ]

// level.survivalCratePoints: the points of the maps Titanfall Online had none for
IncludeScript( "mp/_gamemode_survival_item_points", this )

// Called while the level loads
function SurvivalItem_Precache()
{
	foreach ( model in level.lootAttachmentModels )
		PrecacheModel( model )
	PrecacheModel( SURVIVAL_LOOT_MODEL_CASE )
	PrecacheModel( SURVIVAL_LOOT_MODEL_LIFE )
	foreach ( weaponRef in level.lootOutlineWeapons )
		PrecacheModel( SurvivalLoot_GetOutlineModel( weaponRef ) )

	Minimap_PrecacheMaterial( SURVIVAL_LOOT_MINIMAP_WEAPON )
	Minimap_PrecacheMaterial( SURVIVAL_LOOT_MINIMAP_LIFE )

	AddClientCommandCallback( "SurvivalLootPickup", ClientCommand_SurvivalLootPickup )
	AddSpawnCallback( "prop_dynamic", LootItemSpawned )
}

function UpdateItemSpawn()
{
	// Titanfall Online's own points, made for its Survival copies of the two maps (mp_nexus_survival and
	// mp_swampland_survival), then the ones written for the other maps, then the points of interest of a map that lists them
	local MapName = GetMapName()
	if ( MapName == "mp_swampland" )
	{
		InitItemSpawnPoints_Swampland()
		InitLifeSpawnPoints_Swampland()
		InitItemSpawnGroup()
	}
	else if ( MapName == "mp_nexus" )
	{
		InitItemSpawnPoints()
		InitLifeSpawnPoints()
		InitItemSpawnGroup()
	}
	else if ( MapName in level.survivalCratePoints )
	{
		local Points = level.survivalCratePoints[MapName]()
		SetItemSpawnPoints( Points.items )
		SetLifeSpawnPoints( Points.life )
		InitItemSpawnGroup()
	}
	else if ( "mapPointsOfInterest" in level )
	{
		SetPOICratePoints( level.mapPointsOfInterest )
	}
	else
	{
		// a map without crate points, loaded by hand (MapSupportsMode keeps it out of the lobby): a match without loot
		printt( "Survival: no crate points for " + MapName + ", no loot in this match" )
		return
	}

	foreach ( i, point in level.itemSpawnPoints )
		level.items[i] <- null

	InitItemList()
	delaythread( SURVIVAL_ITEM_SPAWN_DELAY ) SpawnItemInGroups()
	delaythread( SURVIVAL_ITEM_LIFE_DELAY ) SpawnLifeItem()
}

// Puts a loot item on the ground under `origin`. loot: { kind = SURVIVAL_LOOT_*, ref, mods } (_survival_loot.nut).
// lifetime: seconds it lies there once it can be taken, null for an item the caller takes away (a spawn point's).
function CreateLootItem( origin, yaw, loot, flags, lifetime = null )
{
	local model
	local angles = Vector( 0, yaw, 0 )
	local lift = 0
	switch ( loot.kind )
	{
		case SURVIVAL_LOOT_WEAPON:
			model = GetWeaponInfoFileKeyField_Global( loot.ref, "playermodel" )
			angles = Vector( 0, yaw, 90 )	// on its side
			lift = SURVIVAL_LOOT_WEAPON_LIFT
			if ( ArrayContains( level.lootOutlineWeapons, loot.ref ) )
				flags = flags | SURVIVAL_LOOT_FLAG_OUTLINE
			break

		case SURVIVAL_LOOT_ATTACHMENT:
			model = loot.ref in level.lootAttachmentModels ? level.lootAttachmentModels[loot.ref] : SURVIVAL_LOOT_MODEL_CASE
			break

		case SURVIVAL_LOOT_LIFE:
			model = SURVIVAL_LOOT_MODEL_LIFE
			break
	}

	local ground = SurvivalLoot_GetGround( origin )
	local delay = ( flags & SURVIVAL_LOOT_FLAG_DELAYED ) ? SURVIVAL_ITEM_ENABLE_DELAY : 0

	// Titanfall Online had an entity class for each kind of crate, prop_spawn_item and prop_life_item. Here an item is a
	// prop_dynamic and its name tells the client what it is. The name is set before the spawn so the client has it when
	// the entity is created.
	local item = CreateEntity( "prop_dynamic" )
	item.SetOrigin( ground + Vector( 0, 0, lift ) )
	item.SetAngles( angles )
	item.kv.model = model
	item.kv.solid = 0
	item.kv.fadedist = -1
	item.SetName( SurvivalLoot_EncodeName( loot.kind, loot.ref, loot.mods, flags, Time() + delay ) )
	item.s.loot <- loot
	item.s.ground <- ground
	item.s.yaw <- yaw
	item.s.enabled <- false
	item.s.lifetime <- lifetime

	DispatchSpawn( item, false )	// LootItemSpawned

	if ( flags & SURVIVAL_LOOT_FLAG_BEACON )
	{
		local MinimapMaterial = loot.kind == SURVIVAL_LOOT_LIFE ? SURVIVAL_LOOT_MINIMAP_LIFE : SURVIVAL_LOOT_MINIMAP_WEAPON
		item.Minimap_SetDefaultMaterial( MinimapMaterial )
		item.Minimap_SetFriendlyMaterial( MinimapMaterial )
		item.Minimap_SetEnemyMaterial( MinimapMaterial )
		item.Minimap_SetObjectScale( 0.11 )
		item.Minimap_SetAlignUpright( true )
		item.Minimap_SetClampToEdge( true )
		item.Minimap_SetFriendlyHeightArrow( true )
		item.Minimap_SetEnemyHeightArrow( true )
		item.Minimap_SetZOrder( 10 )

		local playerArray = GetPlayerArray()
		foreach ( player in playerArray )
		{
			item.Minimap_AlwaysShow( TEAM_SPECTRE, player )
		}
	}

	thread LootItemThink( item, delay )

	return item
}

// The ground under a point, which is the point itself if nothing is found within reach. A spawn point is on the ground
// already; what lies beside it, or is left where a player stands on a slope, need not be.
function SurvivalLoot_GetGround( origin )
{
	local start = origin + Vector( 0, 0, 24 )
	local end = origin - Vector( 0, 0, 72 )
	local fraction = TraceLineSimple( start, end, null )
	if ( fraction <= 0.0 || fraction >= 1.0 )
		return origin

	return start + ( end - start ) * fraction
}

// The sight and the muzzle a weapon on the ground shows with its mods: the bodygroups its weapon file names.
// This is a spawn callback because the engine runs one outside of any script thread, and most loot is made in one:
// GetWeaponInfoFileKeyField_WithMods_Global fails in a thread ("Second parameter is not an array").
function LootItemSpawned( item )
{
	if ( !( "loot" in item.s ) || item.s.loot.kind != SURVIVAL_LOOT_WEAPON )
		return

	local weaponRef = item.s.loot.ref
	local mods = item.s.loot.mods
	for ( local i = 1; ; i++ )
	{
		local bodygroup = GetWeaponInfoFileKeyField_Global( weaponRef, "bodygroup" + i + "_name" )
		if ( bodygroup == null )
			return

		local index = item.FindBodyGroup( bodygroup )
		if ( index < 0 )
			continue

		local state = mods.len() ? GetWeaponInfoFileKeyField_WithMods_Global( weaponRef, mods, "bodygroup" + i + "_set" ) : GetWeaponInfoFileKeyField_Global( weaponRef, "bodygroup" + i + "_set" )
		item.SetBodygroup( index, state == null ? 0 : state )
	}
}

function LootItemThink( item, delay )
{
	item.EndSignal( "OnDestroy" )

	if ( delay > 0 )
	{
		item.Hide()
		wait delay
		item.Show()
	}

	item.s.enabled = true

	if ( item.s.lifetime == null )
		return

	wait item.s.lifetime
	item.Destroy()
}

// The item with that entity index, asked for by the client of a player who looks at it from close by
function ClientCommand_SurvivalLootPickup( player, ... )
{
	if ( vargc != 1 )
		return false

	local item
	try
	{
		item = GetEntByIndex( vargv[0].tointeger() )
	}
	catch ( exception )
	{
		return false
	}

	// taken or gone in the meantime, or not open yet
	if ( !IsValid( item ) || !( "loot" in item.s ) || !item.s.enabled )
		return true

	// the loot is for survivors. A Spectre player's client does not ask.
	if ( !IsAlive( player ) || player.IsTitan() || player.GetTeam() == TEAM_SPECTRE )
		return true

	if ( Distance( player.EyePosition(), item.GetOrigin() ) > SURVIVAL_LOOT_USE_RANGE + SURVIVAL_LOOT_USE_SLACK )
		return true

	PickupItem( player, item )
	return true
}

// Gives the weapon once the weapon it replaces ( takeWeaponName, taken by the caller ) is gone. ammo: { clip, stock } of a
// weapon that is given again with other mods (SurvivalLoot_RefitWeapon), which keeps what it had loaded.
function GiveWeapon( player, name, takeWeaponName, mods, activate = true, ammo = null )
{
	player.EndSignal( "OnDeath" )
	player.EndSignal( "OnDestroy" )
	player.EndSignal( "Disconnected" )

	print_digm( player.GetPlayerName() + " name = " + name + " takeWeaponName = " + takeWeaponName )

	while ( 1 )
	{
		local find = false

		foreach ( weapon in player.GetMainWeapons() )
		{
			if ( weapon.GetClassname() == takeWeaponName )
			{
				find = true
				break
			}
		}

		if ( find == false )
		{
			if ( player.IsTitan() )
				return
			print_digm( player.GetPlayerName() + " GiveWeapon name = " + name + " takeWeaponName = " + takeWeaponName )
			player.GiveWeapon( name, mods )
			if ( ammo != null )
			{
				foreach ( weapon in player.GetMainWeapons() )
				{
					if ( weapon.GetClassname() != name )
						continue

					// without the Extended Magazine it had, it holds less
					weapon.SetWeaponPrimaryClipCount( min( ammo.clip, player.GetWeaponAmmoMaxLoaded( weapon ) ) )
					weapon.SetWeaponPrimaryAmmoCount( ammo.stock )
				}
			}
			if ( activate )
				player.SetActiveWeapon( name )
			return
		}

		wait 0
	}
}

// The mods a weapon is given with: the attachments, for a primary weapon the mods of the player's skills, and the
// Hammond's own. weaponRef may be a weapon's class.
function SurvivalLoot_GetWeaponMods( player, weaponRef, attachments )
{
	local mods = clone attachments
	if ( SurvivalLoot_IsPrimaryWeapon( weaponRef ) )
		mods.extend( level.PlayerDatas[player.GetPlayerIndex()].PrimaryMods )
	else if ( weaponRef == SURVIVAL_SPAWN_PISTOL )
		mods.extend( level.survivalPistolMods )
	return mods
}

// Puts other attachments on a weapon the player has. Only a weapon that is given shows its sight in his hands, so it
// is: with the ammunition it had, and in his hands again if it was.
function SurvivalLoot_RefitWeapon( player, weapon, attachments )
{
	local name = weapon.GetClassname()
	local ammo = { clip = weapon.GetWeaponPrimaryClipCount(), stock = weapon.GetWeaponPrimaryAmmoCount() }
	local activate = player.GetActiveWeapon() == weapon

	player.TakeWeapon( name )
	thread GiveWeapon( player, name, name, SurvivalLoot_GetWeaponMods( player, name, attachments ), activate, ammo )
}

function PickupItem( player, item )
{
	local loot = item.s.loot
	print_digm( player.GetPlayerName() + " item = " + loot.ref )

	switch ( loot.kind )
	{
		case SURVIVAL_LOOT_WEAPON:
		{
			local takeWeaponName = ""
			local replaced = SurvivalLoot_ReplacedWeapon( player )
			if ( replaced != null )
			{
				takeWeaponName = replaced.GetClassname()
				SurvivalLoot_Leave( item, { kind = SURVIVAL_LOOT_WEAPON, ref = SurvivalLoot_WeaponRef( takeWeaponName ), mods = SurvivalLoot_GetAttachments( replaced ) } )
				player.TakeWeapon( takeWeaponName )
			}

			thread GiveWeapon( player, SurvivalLoot_WeaponClass( loot.ref ), takeWeaponName, SurvivalLoot_GetWeaponMods( player, loot.ref, loot.mods ) )
			break
		}
		case SURVIVAL_LOOT_ATTACHMENT:
		{
			// none of his weapons takes it, or they have it: the item stays, and his client has told him why
			local weapon = SurvivalLoot_WeaponForAttachment( player, loot.ref )
			if ( weapon == null )
				return

			local attachments = SurvivalLoot_GetAttachments( weapon )
			local replaced = SurvivalLoot_ReplacedAttachment( weapon, loot.ref )
			if ( replaced != null )
			{
				ArrayRemove( attachments, replaced )
				SurvivalLoot_Leave( item, { kind = SURVIVAL_LOOT_ATTACHMENT, ref = replaced, mods = [] } )
			}
			attachments.append( loot.ref )

			SurvivalLoot_RefitWeapon( player, weapon, attachments )
			Remote.CallFunction_NonReplay( player, "ServerCallback_SurvivalLootFitted" )
			break
		}
		case SURVIVAL_LOOT_LIFE:
		{
			Survival_TakeRespawnTokenItem( player )
			Remote.CallFunction_NonReplay( player, "ServerCallback_SurvivalRespawnTokenTaken" )
			break
		}
	}

	if ( DestroyItem( item ) )
		DelaySpawnItem()
	else if ( DestroyLifeItem( item ) )
		DelaySpawnLifeItem()
	else
		item.Destroy()
}

// What a player had, left where the item he took for it was
function SurvivalLoot_Leave( item, loot )
{
	CreateLootItem( item.s.ground, item.s.yaw, loot, 0, SURVIVAL_LOOT_DROP_TIME )
}

// A random sight or mod of the weapon, null if it has none
function SurvivalItem_PickWeaponAttachment( weaponRef, sight )
{
	local refs = []
	foreach ( subitem in sight ? GetAllItemAttachments( weaponRef ) : GetAllItemMods( weaponRef ) )
	{
		if ( !( subitem.ref in level.lootDefaultSights ) )
			refs.append( subitem.ref )
	}

	return refs.len() ? Random( refs ) : null
}

// The weapon of a spawn point, which may have a sight and a mod on it, and up to two sights or mods beside it
function SpawnPointLoot( SpawnPointsIndex, GroupIndex )
{
	local ItemSpawnPoint = level.itemSpawnPoints[SpawnPointsIndex]
	local ItemIndex = SurvivalItem_PickItemIndex()
	local weaponRef = level.itemList[ItemIndex].itemName

	local mods = []
	if ( RandomFloat( 0, 1 ) < SURVIVAL_LOOT_SIGHT_CHANCE )
	{
		local sight = SurvivalItem_PickWeaponAttachment( weaponRef, true )
		if ( sight != null )
			mods.append( sight )
	}
	if ( RandomFloat( 0, 1 ) < SURVIVAL_LOOT_MOD_CHANCE )
	{
		local mod = SurvivalItem_PickWeaponAttachment( weaponRef, false )
		if ( mod != null )
			mods.append( mod )
	}

	local yaw = ItemSpawnPoint.angles.y
	local flags = SURVIVAL_LOOT_FLAG_BEACON | SURVIVAL_LOOT_FLAG_DELAYED
	local item = CreateLootItem( ItemSpawnPoint.pos, yaw, { kind = SURVIVAL_LOOT_WEAPON, ref = weaponRef, mods = mods }, flags )
	item.s.index <- SpawnPointsIndex
	item.s.itemIndex <- ItemIndex
	item.s.itemGroupIndex <- GroupIndex
	level.items[SpawnPointsIndex] = item

	// they go when the weapon would by itself, taken or not
	local besideCount = Random( [ 0, 0, 1, 1, 2 ] )
	local besideYaw = RandomFloat( 0, 360 )
	for ( local i = 0; i < besideCount; i++ )
	{
		local angle = besideYaw + i * 150
		local offset = Vector( deg_cos( angle ), deg_sin( angle ), 0 ) * SURVIVAL_LOOT_BESIDE_RADIUS
		local loot = { kind = SURVIVAL_LOOT_ATTACHMENT, ref = Random( level.lootAttachmentPool ), mods = [] }
		CreateLootItem( ItemSpawnPoint.pos + offset, RandomFloat( 0, 360 ), loot, SURVIVAL_LOOT_FLAG_DELAYED, SURVIVAL_ITEM_DESTROY_TIME )
	}

	return item
}

// A random index of level.itemList: once a player has learned the Titanfall skill (level.survivalTitanSkillLearned) the
// Charge Rifle and the Sidewinder weigh SURVIVAL_ITEM_TITAN_WEAPON_WEIGHT, every other weapon 1
function SurvivalItem_PickItemIndex()
{
	local weights = []
	local total = 0
	foreach ( i, item in level.itemList )
	{
		local weight = 1
		if ( level.survivalTitanSkillLearned && ( item.itemName == "mp_weapon_defender" || item.itemName == "mp_weapon_smr" ) )
			weight = SURVIVAL_ITEM_TITAN_WEAPON_WEIGHT
		weights.append( weight )
		total += weight
	}

	local pick = RandomInt( 0, total )
	foreach ( i, weight in weights )
	{
		if ( pick < weight )
			return i
		pick -= weight
	}
	return weights.len() - 1
}

// Every weapon needs its "#SURVIVAL_ITEM_<itemName>" string registered in _remote_functions.nut
function InitItemList()
{
	local Items = [
		{ itemName = "mp_weapon_rspn101" },
		{ itemName = "mp_weapon_r97" },
		{ itemName = "mp_weapon_shotgun" },
		{ itemName = "mp_weapon_dmr" },
		{ itemName = "mp_weapon_g2" },
		{ itemName = "mp_weapon_lmg" },
		{ itemName = "mp_weapon_car" },
		{ itemName = "mp_weapon_hemlok" },
		{ itemName = "mp_weapon_sr_valkyrie" },
		{ itemName = "mp_weapon_mgl" },
		{ itemName = "mp_weapon_smr" },
		{ itemName = "mp_weapon_defender" }
	]
	Assert( Items.len() == SURVIVAL_ITEM_LIST_MAX )

	foreach ( i, item in Items )
	{
		level.itemList[i] <- item
	}

	// The sights and mods that lie beside weapons: those of the weapons above and of the Hammond, each as often as a
	// weapon takes it
	local weaponRefs = [ SURVIVAL_SPAWN_PISTOL ]
	foreach ( item in Items )
		weaponRefs.append( item.itemName )

	foreach ( weaponRef in weaponRefs )
	{
		local subitems = GetAllItemAttachments( weaponRef )
		subitems.extend( GetAllItemMods( weaponRef ) )
		foreach ( subitem in subitems )
		{
			if ( !( subitem.ref in level.lootDefaultSights ) )
				level.lootAttachmentPool.append( subitem.ref )
		}
	}
}

function SetItemSpawnPoints( Points )
{
	Assert( Points.len() == SURVIVAL_ITEM_SPAWN_POINT_MAX )

	foreach ( i, pos in Points )
	{
		level.itemSpawnPoints[i] <- {}
		level.itemSpawnPoints[i].pos <- pos
		level.itemSpawnPoints[i].angles <- Vector( 0, 90, 0 )
	}
}

function SetLifeSpawnPoints( Points )
{
	Assert( Points.len() == SURVIVAL_ITEM_LIFE_POINT_MAX )

	foreach ( i, pos in Points )
	{
		level.itemLifePoints[i] <- {}
		level.itemLifePoints[i].pos <- pos
		level.itemLifePoints[i].angles <- Vector( 0, 90, 0 )
	}
}

// A group of weapon crate points per point of interest with crates, with as many weapons out as teams start there first
function SetPOICratePoints( pois )
{
	local itemIndex = 0
	local lifeIndex = 0
	local groupIndex = 0
	level.itemSpawnMax = 0

	foreach ( poi in pois )
	{
		if ( !( "crates" in poi ) )
			continue

		local capacity = "startTeams" in poi ? poi.startTeams : 1
		level.itemSpawnGroup[groupIndex] <- []
		level.itemGroupCapacity[groupIndex] <- capacity
		level.itemSpawnMax += capacity

		foreach ( pos in poi.crates )
		{
			level.itemSpawnPoints[itemIndex] <- { pos = pos, angles = Vector( 0, RandomFloat( 0, 360 ), 0 ) }
			level.itemSpawnGroup[groupIndex].append( itemIndex )
			itemIndex++
		}
		groupIndex++

		foreach ( pos in poi.lifeCrates )
		{
			level.itemLifePoints[lifeIndex] <- { pos = pos, angles = Vector( 0, RandomFloat( 0, 360 ), 0 ) }
			lifeIndex++
		}
	}

	printt( "Survival: " + itemIndex + " weapon crate points in " + groupIndex + " points of interest, " + level.itemSpawnMax + " weapons out at a time; " + lifeIndex + " life crate points, a life out for every " + SURVIVAL_ITEM_LIFE_PLAYERS_PER_CRATE + " players" )
}

// mp_nexus
function InitItemSpawnPoints()
{
	SetItemSpawnPoints( [
		Vector( 387, -3400, 0 ),
		Vector( 407, -1820, 6 ),
		Vector( -1489, -3207, 0 ),
		Vector( -1684, -1675, 0 ),
		Vector( 586, -1143, 128 ),
		Vector( 117, -455, 178 ),
		Vector( -458, -55, 174 ),
		Vector( -3868, -1656, 0 ),
		Vector( -3547, 150, 175 ),
		Vector( -946, 109, 512 ),
		Vector( -1900, 572, 176 ),
		Vector( -2757, 2469, 244 ),
		Vector( -1138, 2012, 440 ),
		Vector( 581, 2553, 452 ),
		Vector( 757, 3886, 473 ),
		Vector( 143, 531, 180 ),
		Vector( -437, 4786, 498 ),
		Vector( 247, 914, 640 ),
		Vector( 1606, -645, 377 ),
		Vector( 1422, 822, 182 ),
		Vector( 2874, 901, 266 ),
		Vector( 3069, 2067, 280 ),
		Vector( 2905, -2022, 0 ),
		Vector( 2624, 105, 473 )
	] )
}

function InitItemSpawnPoints_Swampland()
{
	SetItemSpawnPoints( [
		Vector( -4593, -5938, 32 ),
		Vector( -2320, -6272, 80 ),
		Vector( -3482, -4165, 6 ),
		Vector( -1344, -4672, 0 ),
		Vector( -294, -2310, 6 ),
		Vector( -60, -705, 236 ),
		Vector( 253, 1544, 6 ),
		Vector( -544, 3744, 0 ),
		Vector( -663, 5897, 6 ),
		Vector( -2200, 4890, 15 ),
		Vector( -2755, 3846, 6 ),
		Vector( -2890, 2261, 6 ),
		Vector( -3446, -116, -47 ),
		Vector( -2545, -593, 70 ),
		Vector( -4588, -2117, 56 ),
		Vector( -7052, -1289, -149 ),
		Vector( -5557, 2257, 6 ),
		Vector( -3039, 1878, 6 ),
		Vector( -1952, 5696, 0 ),
		Vector( -248, 1199, 234 ),
		Vector( -65, 2374, 6 ),
		Vector( -2178, -1742, 6 ),
		Vector( -4908, -2911, 77 ),
		Vector( -6718, -2207, -150 )
	] )
}

function InitItemSpawnGroup()
{
	local Index = 0
	for ( local i = 0; i < SURVIVAL_ITEM_SPAWN_GROUP_MAX; ++i )
	{
		level.itemSpawnGroup[i] <- []
		level.itemGroupCapacity[i] <- 1
		level.itemSpawnMax = SURVIVAL_ITEM_SPAWN_MAX

		for ( local j = 0; j < SURVIVAL_ITEM_SPAWN_GROUP_ELEMENT; ++j )
		{
			level.itemSpawnGroup[i].append( j + Index )
		}

		Index += SURVIVAL_ITEM_SPAWN_GROUP_ELEMENT
	}
}

// Puts weapons in random groups with room for one (fewer weapons out than their capacity, and a free point inside the ring)
// until level.itemSpawnMax weapons are out
function SpawnItemInGroups()
{
	while ( level.itemUsingGroup.len() < level.itemSpawnMax )
	{
		local crateCounts = {}
		foreach ( GroupIndex in level.itemUsingGroup )
			crateCounts[GroupIndex] <- ( GroupIndex in crateCounts ? crateCounts[GroupIndex] : 0 ) + 1

		local Indexes = []
		foreach ( GroupIndex, capacity in level.itemGroupCapacity )
		{
			if ( ( GroupIndex in crateCounts ? crateCounts[GroupIndex] : 0 ) < capacity && SurvivalItem_GetGroupFreePoints( GroupIndex ).len() )
				Indexes.append( GroupIndex )
		}
		if ( !Indexes.len() )
			return

		SpawnItem_Group( Random( Indexes ) )
	}
}

// The group's crate points without a weapon that are inside the ring, SURVIVAL_RING_SPAWN_MARGIN from its edge (all its free
// ones on a map without it). The ring can leave a group fewer points than its capacity: a group without one gets no weapon,
// a weapon put where another one is would leave as many out and SpawnItemInGroups would never be done.
function SurvivalItem_GetGroupFreePoints( GroupIndex )
{
	local Points = []
	foreach ( PointIndex in level.itemSpawnGroup[GroupIndex] )
	{
		if ( level.items[PointIndex] == null && SurvivalRing_IsInside( level.itemSpawnPoints[PointIndex].pos, SURVIVAL_RING_SPAWN_MARGIN ) )
			Points.append( PointIndex )
	}
	return Points
}

// A weapon at a random free point of the group, which has one (SpawnItemInGroups)
function SpawnItem_Group( GroupIndex )
{
	local item = SpawnPointLoot( Random( SurvivalItem_GetGroupFreePoints( GroupIndex ) ), GroupIndex )
	level.itemUsingGroup.append( GroupIndex )
	thread DelayDestroyItem( item )
}

// Debug: a weapon at every spawn point
function SpawnAllItem()
{
	foreach ( GroupIndex, Points in level.itemSpawnGroup )
	{
		foreach ( SpawnPointsIndex in Points )
		{
			if ( level.items[SpawnPointsIndex] == null )
				SpawnPointLoot( SpawnPointsIndex, GroupIndex )
		}
	}
}

// Takes a spawn point's weapon away. False for anything else.
function DestroyItem( item )
{
	if ( !IsValid( item ) || !( "index" in item.s ) || level.items[item.s.index] != item )
		return false

	local FindIndex = level.items[item.s.index].s.itemGroupIndex
	for ( local i = 0; i < level.itemUsingGroup.len(); ++i )
	{
		if ( level.itemUsingGroup[i] == FindIndex )
		{
			level.itemUsingGroup.remove( i )
			break
		}
	}

	level.items[item.s.index] = null
	item.Destroy()

	return true
}

function DestroyLifeItem( item )
{
	if ( !IsValid( item ) || !ArrayContains( level.lifeItemsOut, item ) )
		return false

	ArrayRemove( level.lifeItemsOut, item )
	item.Destroy()

	return true
}

function DelaySpawnItem()
{
	local SpawnDelay = RandomInt( 7, 15 )
	delaythread( SpawnDelay ) SpawnItemInGroups()
}

function DelaySpawnLifeItem()
{
	local SpawnDelay = RandomInt( 7, 15 )
	delaythread( SpawnDelay ) SpawnLifeItem()
}

function DelayDestroyItem( item )
{
	wait SURVIVAL_ITEM_ENABLE_DELAY + SURVIVAL_ITEM_DESTROY_TIME
	if ( DestroyItem( item ) )
	{
		DelaySpawnItem()
	}
}

function DelayDestroyLifeItem( item )
{
	wait SURVIVAL_ITEM_ENABLE_DELAY + SURVIVAL_ITEM_LIFE_DESTROY_TIME
	if ( DestroyLifeItem( item ) )
	{
		DelaySpawnLifeItem()
	}
}

// mp_nexus
function InitLifeSpawnPoints()
{
	SetLifeSpawnPoints( [
		Vector( -1550, -960, 384 ),
		Vector( -3805, -2566, 0 ),
		Vector( 1780, -1535, 256 ),
		Vector( 2054, 3146, 292 ),
		Vector( -1426, 3257, 374 ),
		Vector( 1470, 1123, 904 ),
		Vector( -422, -3125, 0 ),
		Vector( -3440, 2387, 215 ),
		Vector( 247, 5913, 230 ),
		Vector( 3501, 316, 201 ),
		Vector( 694, -468, 608 ),
		Vector( 10, 3134, 892 )
	] )
}

function InitLifeSpawnPoints_Swampland()
{
	SetLifeSpawnPoints( [
		Vector( -3581, 2582, 42 ),
		Vector( -2319, 3967, 6 ),
		Vector( -1696, 5440, 0 ),
		Vector( 52, 3512, 6 ),
		Vector( -1944, 1206, 240 ),
		Vector( -1834, -532, 220 ),
		Vector( -5187, -5315, 6 ),
		Vector( -1536, -6128, 80 ),
		Vector( -4454, -3530, 214 ),
		Vector( -2160, -2656, 280 ),
		Vector( -1271, -1758, 10 ),
		Vector( -307, 1303, 234 )
	] )
}

// Lives out at a time: one, and on a map that lists its points of interest one for every
// SURVIVAL_ITEM_LIFE_PLAYERS_PER_CRATE players in the match
function SurvivalItem_GetLifeItemMax()
{
	if ( !level.pointsOfInterest )
		return 1

	return max( 1, ( GetPlayerArray().len() + SURVIVAL_ITEM_LIFE_PLAYERS_PER_CRATE - 1 ) / SURVIVAL_ITEM_LIFE_PLAYERS_PER_CRATE )
}

// Lives at random free life crate points inside the ring until SurvivalItem_GetLifeItemMax() are out
function SpawnLifeItem()
{
	// no new respawn tokens once the closing ring is the last circle
	if ( level.survivalRingFinalReached )
		return

	while ( level.lifeItemsOut.len() < SurvivalItem_GetLifeItemMax() )
	{
		local FreePoints = []
		foreach ( PointIndex, point in level.itemLifePoints )
		{
			local taken = false
			foreach ( item in level.lifeItemsOut )
			{
				if ( item.s.lifePointIndex == PointIndex )
				{
					taken = true
					break
				}
			}
			if ( !taken && SurvivalRing_IsInside( point.pos, SURVIVAL_RING_SPAWN_MARGIN ) )
				FreePoints.append( PointIndex )
		}
		if ( !FreePoints.len() )
			return

		local SpawnPointsIndex = Random( FreePoints )
		local ItemSpawnPoint = level.itemLifePoints[SpawnPointsIndex]
		local flags = SURVIVAL_LOOT_FLAG_BEACON | SURVIVAL_LOOT_FLAG_DELAYED
		local item = CreateLootItem( ItemSpawnPoint.pos, ItemSpawnPoint.angles.y, { kind = SURVIVAL_LOOT_LIFE, ref = "LIFE", mods = [] }, flags )
		item.s.lifePointIndex <- SpawnPointsIndex
		level.lifeItemsOut.append( item )
		thread DelayDestroyLifeItem( item )
	}
}
