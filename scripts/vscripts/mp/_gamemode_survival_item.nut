// Survival: the item crates. Every crate is in one of 24 spawn points of the map, which make four groups of six. Three
// crates are out at a time, each in a group of its own, with a random weapon. A fourth kind of crate, at one of 12 other
// points, gives a life. A crate cannot be opened for SURVIVAL_ITEM_ENABLE_DELAY seconds, is taken by the first survivor who
// uses it, and goes away by itself after a minute.
// A map that lists its points of interest with crate points (level.mapPointsOfInterest: Kings Canyon) has a group per point
// of interest instead, each with as many crates out as teams start there (startTeams), and a life crate out for every
// SURVIVAL_ITEM_LIFE_PLAYERS_PER_CRATE players in the match, at the points of interest's life crate points. Crates are
// only put inside the closing ring (mp/_survival_ring.nut), so fewer are out while it holds fewer points of interest.

level.items 				<- {}		// spawn point index -> crate, null for a free point
level.itemList				<- {}		// what a crate can hold
level.itemSpawnPoints		<- {}
level.itemSpawnGroup		<- {}		// group index -> spawn point indexes
level.itemGroupCapacity		<- {}		// group index -> how many crates it has out at most
level.itemSpawnMax			<- 0		// weapon crates out at a time, set with the groups
level.itemUsingGroup		<- []		// the group of each crate out

level.lifeItemsOut 			<- []		// the life crates out
level.itemLifePoints		<- {}
level.survivalTitanSkillLearned <- false	// a player has learned the Titanfall skill: SurvivalItem_PickItemIndex

ITEM_TYPE_DOUBLEJUMP 		<- 0
ITEM_TYPE_HACKING	 		<- 1
ITEM_TYPE_PRIMARY_WEAPON	<- 2
ITEM_TYPE_SECONDARY_WEAPON	<- 3
ITEM_TYPE_ANTI_TITAN		<- 4
ITEM_TYPE_OFFHAND	 		<- 5
ITEM_TYPE_LIFE				<- 6

const SURVIVAL_ITEM_LIST_MAX = 12
const SURVIVAL_ITEM_TITAN_WEAPON_WEIGHT = 3	// after the first Titanfall skill a crate holds a Charge Rifle or a Sidewinder this much more often
const SURVIVAL_SPAWN_PISTOL = "mp_weapon_semipistol"	// the Hammond P2011 every survivor spawns with (CustomPilotPreset)
const SURVIVAL_ITEM_SPAWN_POINT_MAX = 24
const SURVIVAL_ITEM_SPAWN_GROUP_MAX = 4
const SURVIVAL_ITEM_SPAWN_GROUP_ELEMENT = 6
const SURVIVAL_ITEM_SPAWN_MAX = 3			// weapon crates out at a time
const SURVIVAL_ITEM_SPAWN_DELAY = 60
const SURVIVAL_ITEM_DESTROY_TIME = 60

const SURVIVAL_ITEM_LIFE_POINT_MAX = 12
const SURVIVAL_ITEM_LIFE_DELAY = 90
const SURVIVAL_ITEM_LIFE_DESTROY_TIME = 100
const SURVIVAL_ITEM_LIFE_PLAYERS_PER_CRATE = 16	// a map with points of interest: a life crate out for each of these players in the match

// The names the client knows the crates by, see client/cl_gamemode_survival_item.nut
const SURVIVAL_ITEM_NAME = "survival_item"
const SURVIVAL_LIFE_ITEM_NAME = "survival_life_item"

// level.survivalCratePoints: the points of the maps Titanfall Online had none for
IncludeScript( "mp/_gamemode_survival_item_points", this )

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
		// a map without crate points, loaded by hand (MapSupportsMode keeps it out of the lobby): a match without crates
		printt( "Survival: no crate points for " + MapName + ", no crates in this match" )
		return
	}

	foreach ( i, point in level.itemSpawnPoints )
		level.items[i] <- null

	InitItemList()
	delaythread( SURVIVAL_ITEM_SPAWN_DELAY ) SpawnItemInGroups()
	delaythread( SURVIVAL_ITEM_LIFE_DELAY ) SpawnLifeItem()
}

function CreateDropItem( origin, angles, type, name )
{
	local IsLifeItem = type == ITEM_TYPE_LIFE

	// Titanfall Online had an entity class for each kind of crate, prop_spawn_item and prop_life_item. Here a crate is a
	// prop_dynamic and its name tells the client which kind it is. The name is set before the spawn so the client has it
	// when the entity is created.
	local item = CreateEntity( "prop_dynamic" )
	item.SetOrigin( origin )
	item.SetAngles( angles )
	item.kv.model = LOADOUT_CRATE_MODEL
	item.kv.solid = 2
	item.kv.fadedist = -1
	item.SetName( IsLifeItem ? SURVIVAL_LIFE_ITEM_NAME : SURVIVAL_ITEM_NAME )
	item.s.type <- type
	item.s.name <- name

	DispatchSpawn( item, false )

	local MinimapMaterial = IsLifeItem ? "hardpoint_enemy_a" : "hardpoint_friendly_a"
	item.Minimap_SetDefaultMaterial( GetMinimapMaterial( MinimapMaterial ) )
	item.Minimap_SetFriendlyMaterial( GetMinimapMaterial( MinimapMaterial ) )
	item.Minimap_SetEnemyMaterial( GetMinimapMaterial( MinimapMaterial ) )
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

	thread ItemSpawn_Internal( item )

	return item
}

function ItemSpawn_Internal( item )
{
	local IsLifeItem = item.s.type == ITEM_TYPE_LIFE
	item.Hide()
	wait SURVIVAL_ITEM_ENABLE_DELAY

	// the spawn point got a new crate in the meantime
	if ( !IsValid( item ) )
		return

	item.Show()

	// a prop_dynamic is not usable by itself
	item.SetUsable()
	item.SetUsableByGroup( "pilot" )
	// "Press %use% to take the <weapon>" ( "#SURVIVAL_ITEM_PROMPT_<itemName>" )
	item.SetUsePrompts( "#SURVIVAL_ITEM_PROMPT_" + item.s.name, "#SURVIVAL_ITEM_PROMPT_" + item.s.name )

	if ( !IsLifeItem )
		thread DelayDestroyItem( item )
	else
		thread DelayDestroyLifeItem( item )

	for ( ;; )
	{
		local results = item.WaitSignal( "OnPlayerUse" )
		local player = results.activator

		if ( !IsValid( player ) || !player.IsPlayer() )
			continue

		if ( !IsAlive( player ) || player.IsTitan() )
		{
			print_digm( "player is dead or titan" )
			continue
		}

		// the crates are for survivors. (Titanfall Online stopped waiting here, so a crate a Spectre player had used
		// could not be opened by anyone.)
		if ( player.GetTeam() == TEAM_SPECTRE )
		{
			print_digm( "player is TEAM_SPECTRE" )
			continue
		}

		PickupItem( player, item )
		break
	}
}

// Gives the weapon once the weapon it replaces ( takeWeaponName, taken by the caller ) is gone
function GiveWeapon( player, name, takeWeaponName, isPrimary = true )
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
			if ( isPrimary )
			{
				player.GiveWeapon( name, level.PlayerDatas[player.GetPlayerIndex()].PrimaryMods )
			}
			else
			{
				player.GiveWeapon( name )
			}
			player.SetActiveWeapon( name )
			return
		}

		wait 0
	}
}

function PickupItem( player, item )
{
	print_digm( player.GetPlayerName() + " item = " + item.s.name )
	local type = item.s.type
	local name = item.s.name
	local IsLifeItem = type == ITEM_TYPE_LIFE

	switch ( type )
	{
		case ITEM_TYPE_HACKING:
		{
			level.hacking[player.GetPlayerIndex()] <- true
			player.SetHacking( true )
			break
		}
		case ITEM_TYPE_PRIMARY_WEAPON:
		{
			thread GiveWeapon( player, name, SurvivalItem_TakeWeaponFor( player, false ) )
			break
		}
		case ITEM_TYPE_SECONDARY_WEAPON:
		{
			local takeWeaponName = ""

			foreach ( weapon in player.GetMainWeapons() )
			{
				local is_sidearm = weapon.GetWeaponInfoFileKeyField( "is_sidearm" )

				if ( is_sidearm == 1 )
				{
					player.TakeWeapon( weapon.GetClassname() )
					takeWeaponName = weapon.GetClassname()
					break
				}
			}

			thread GiveWeapon( player, name, takeWeaponName, false )
			break
		}
		case ITEM_TYPE_ANTI_TITAN:
		{
			thread GiveWeapon( player, name, SurvivalItem_TakeWeaponFor( player, true ), false )
			break
		}
		case ITEM_TYPE_OFFHAND:
		{
			if ( IsValid( player.GetOffhandWeapon( 0 ) ) )
				player.TakeOffhandWeapon( 0 )
			player.GiveOffhandWeapon( name, 0 )
			break
		}
		case ITEM_TYPE_DOUBLEJUMP:
		{
			level.doublejump[player.GetPlayerIndex()] <- true
			level.wallrun[player.GetPlayerIndex()] <- true
			player.SetDoubleJump( true )
			player.SetWallRun( true )
			break
		}
		case ITEM_TYPE_LIFE:
		{
			ObtainLifeItem( player )
			break
		}
	}

	local itemName = "#SURVIVAL_ITEM_" + name
	Remote.CallFunction_NonReplay( player, "ServerCallback_Announcement", GetStringID( itemName ), 0 )

	if ( !IsLifeItem )
	{
		DestroyItem( item )
		DelaySpawnItem()
	}
	else
	{
		DestroyLifeItem( item )
		DelaySpawnLifeItem()
	}
}

// Takes the weapon a primary or anti-Titan weapon from a crate replaces, and returns its name ("" for none): the anti-Titan
// weapon the player has for an anti-Titan weapon, then, with two guns, the Hammond he spawned with, then for a primary
// his primary. With one gun he keeps it.
function SurvivalItem_TakeWeaponFor( player, isAntiTitan )
{
	local weapons = player.GetMainWeapons()
	local replaced = null

	if ( isAntiTitan )
	{
		foreach ( weapon in weapons )
		{
			if ( weapon.GetWeaponInfoFileKeyField( "is_anti_titan" ) == 1 )
			{
				replaced = weapon
				break
			}
		}
	}

	if ( replaced == null && weapons.len() >= 2 )
	{
		foreach ( weapon in weapons )
		{
			if ( weapon.GetClassname() == SURVIVAL_SPAWN_PISTOL )
			{
				replaced = weapon
				break
			}
		}
	}

	if ( replaced == null && !isAntiTitan && weapons.len() >= 2 )
	{
		foreach ( weapon in weapons )
		{
			if ( weapon.GetWeaponInfoFileKeyField( "is_sidearm" ) != 1 && weapon.GetWeaponInfoFileKeyField( "is_anti_titan" ) != 1 )
			{
				replaced = weapon
				break
			}
		}
	}

	if ( replaced == null )
		return ""

	local replacedName = replaced.GetClassname()
	player.TakeWeapon( replacedName )
	return replacedName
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

// Every item needs its "#SURVIVAL_ITEM_<itemName>" string registered in _remote_functions.nut
function InitItemList()
{
	local Items = [
		{ itemType = ITEM_TYPE_PRIMARY_WEAPON,	itemName = "mp_weapon_rspn101" },
		{ itemType = ITEM_TYPE_PRIMARY_WEAPON,	itemName = "mp_weapon_r97" },
		{ itemType = ITEM_TYPE_PRIMARY_WEAPON,	itemName = "mp_weapon_shotgun" },
		{ itemType = ITEM_TYPE_PRIMARY_WEAPON,	itemName = "mp_weapon_dmr" },
		{ itemType = ITEM_TYPE_PRIMARY_WEAPON,	itemName = "mp_weapon_g2" },
		{ itemType = ITEM_TYPE_PRIMARY_WEAPON,	itemName = "mp_weapon_lmg" },
		{ itemType = ITEM_TYPE_PRIMARY_WEAPON,	itemName = "mp_weapon_car" },
		{ itemType = ITEM_TYPE_PRIMARY_WEAPON,	itemName = "mp_weapon_hemlok" },
		{ itemType = ITEM_TYPE_PRIMARY_WEAPON,	itemName = "mp_weapon_sr_valkyrie" },
		{ itemType = ITEM_TYPE_ANTI_TITAN,		itemName = "mp_weapon_mgl" },
		{ itemType = ITEM_TYPE_ANTI_TITAN,		itemName = "mp_weapon_smr" },
		{ itemType = ITEM_TYPE_ANTI_TITAN,		itemName = "mp_weapon_defender" }
	]
	Assert( Items.len() == SURVIVAL_ITEM_LIST_MAX )

	foreach ( i, item in Items )
	{
		level.itemList[i] <- item
	}

	level.LifeItem <- {}
	level.LifeItem.itemTyype <- ITEM_TYPE_LIFE
	level.LifeItem.itemName <- "LIFE"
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

// A group of weapon crate points per point of interest with crates, with as many crates out as teams start there first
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

	printt( "Survival: " + itemIndex + " weapon crate points in " + groupIndex + " points of interest, " + level.itemSpawnMax + " weapon crates out at a time; " + lifeIndex + " life crate points, one out for every " + SURVIVAL_ITEM_LIFE_PLAYERS_PER_CRATE + " players" )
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

// Spawns crates in random groups with room for one (fewer crates out than their capacity, and a free point inside the ring)
// until level.itemSpawnMax crates are out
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

// The group's crate points without a crate that are inside the ring, SURVIVAL_RING_SPAWN_MARGIN from its edge (all its free
// ones on a map without it). The ring can leave a group fewer points than its capacity: a group without one gets no crate,
// a crate put where another one is would leave as many out and SpawnItemInGroups would never be done.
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

// A crate at a random free point of the group, which has one (SpawnItemInGroups)
function SpawnItem_Group( GroupIndex )
{
	local SpawnPointsIndex = Random( SurvivalItem_GetGroupFreePoints( GroupIndex ) )
	local ItemSpawnPoint = level.itemSpawnPoints[SpawnPointsIndex]
	local ItemIndex = SurvivalItem_PickItemIndex()
	local ItemInfo = level.itemList[ItemIndex]

	level.items[SpawnPointsIndex] = CreateDropItem( ItemSpawnPoint.pos, ItemSpawnPoint.angles, ItemInfo.itemType, ItemInfo.itemName )
	level.items[SpawnPointsIndex].s.index <- SpawnPointsIndex
	level.items[SpawnPointsIndex].s.itemIndex <- ItemIndex
	level.items[SpawnPointsIndex].s.itemGroupIndex <- GroupIndex

	level.itemUsingGroup.append( GroupIndex )
}

// Debug: a crate at every spawn point
function SpawnAllItem()
{
	for ( local i = 0; i < SURVIVAL_ITEM_SPAWN_GROUP_MAX; ++i )
	{
		local GroupIndex = i
		for ( local j = 0; j < SURVIVAL_ITEM_SPAWN_GROUP_ELEMENT; ++j )
		{
			local SpawnPointsIndex = ( GroupIndex * SURVIVAL_ITEM_SPAWN_GROUP_ELEMENT ) + j
			local ItemSpawnPoint = level.itemSpawnPoints[SpawnPointsIndex]
			local ItemIndex = SurvivalItem_PickItemIndex()
			local ItemInfo = level.itemList[ItemIndex]

			level.items[SpawnPointsIndex] = CreateDropItem( ItemSpawnPoint.pos, ItemSpawnPoint.angles, ItemInfo.itemType, ItemInfo.itemName )
			level.items[SpawnPointsIndex].s.index <- SpawnPointsIndex
			level.items[SpawnPointsIndex].s.itemIndex <- ItemIndex
			level.items[SpawnPointsIndex].s.itemGroupIndex <- GroupIndex
		}
	}
}

function DestroyItem( item )
{
	if ( !IsValid( item ) || level.items[item.s.index] == null )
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
	wait SURVIVAL_ITEM_DESTROY_TIME
	if ( DestroyItem( item ) )
	{
		DelaySpawnItem()
	}
}

function DelayDestroyLifeItem( item )
{
	wait SURVIVAL_ITEM_LIFE_DESTROY_TIME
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

// Life crates out at a time: one, and on a map that lists its points of interest one for every
// SURVIVAL_ITEM_LIFE_PLAYERS_PER_CRATE players in the match
function SurvivalItem_GetLifeItemMax()
{
	if ( !level.pointsOfInterest )
		return 1

	return max( 1, ( GetPlayerArray().len() + SURVIVAL_ITEM_LIFE_PLAYERS_PER_CRATE - 1 ) / SURVIVAL_ITEM_LIFE_PLAYERS_PER_CRATE )
}

// Life crates at random free life crate points inside the ring until SurvivalItem_GetLifeItemMax() are out
function SpawnLifeItem()
{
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
		local item = CreateDropItem( ItemSpawnPoint.pos, ItemSpawnPoint.angles, level.LifeItem.itemTyype, level.LifeItem.itemName )
		item.s.lifePointIndex <- SpawnPointsIndex
		level.lifeItemsOut.append( item )
	}
}
