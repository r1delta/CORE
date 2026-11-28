
const TITAN_USE_HOLD_PROMPT = "Hold [USE] to Pilot||Hold [USE] to Rodeo"
const TITAN_USE_PRESS_PROMPT = "Press [USE] to Pilot||Press [USE] to Rodeo"

function main()
{
	Globalize( CodeCallback_PlayerRequestClimbInNPCTitan )

	Globalize( NPCTitanNextMode )
	Globalize( NPCTitanInitModeOnPlayerRespawn )
	Globalize( SetupAutoTitan )
	Globalize( SetUpNPCTitanCurrentMode )
	Globalize( SetupNPC_TitanTitle )
	Globalize( SetModelSkinFromSettings )
	Globalize( SetPlayerPetTitan )
	Globalize( AutoTitanChangedEnemy )
	Globalize( PlayAutoTitanConversation )
	Globalize( UpdateFFAAutoTitanRelationships )
	Globalize( UpdateFFAOwnedNPCRelationships )
	Globalize( FFAOwnedNPCRelationshipMonitor )

	Globalize( CreateNPCTitanForPlayer )
	Globalize( CreateNPCTitanFromSettings )
	Globalize( CreateSpawnNPCTitanTemplate )
	Globalize( CreateDefaultNPCTitanTemplate )
	Globalize( SpawnNPCTitan )
	Globalize( ClientCommand_TrailerTitanDrop )
	Globalize(ApplyModelSkinToEntity)
	Globalize( SetupFollowTitan )
	Globalize( FreeAutoTitan )

	if ( GetDeveloperLevel() > 0 )
		AddClientCommandCallback( "TrailerTitanDrop", ClientCommand_TrailerTitanDrop )

	RegisterSignal( "ChangedTitanMode" )

	AddSoulDeathFunc( AutoTitanDestroyedCheck )

	Minimap_PrecacheMaterial( "vgui/HUD/threathud_titan_friendlyself" )
	Minimap_PrecacheMaterial( "vgui/HUD/threathud_titan_friendlyself_guard" )
}

function ClearFFAOwnedNPCRelationshipEntities( relationships )
{
	foreach ( relationship in relationships )
	{
		if ( !IsValid_ThisFrame( relationship ) )
			continue

		relationship.Fire( "RevertToDefaultRelationship" )
		relationship.Kill()
	}

	relationships.clear()
}

function ClearFFAOwnedNPCRelationships( npc )
{
	if ( !( "ffaAiRelationships" in npc.s ) )
		return

	ClearFFAOwnedNPCRelationshipEntities( npc.s.ffaAiRelationships )
}

function FFAOwnedNPCRelationshipLifetime( npc, relationships )
{
	npc.EndSignal( "OnDeath" )
	npc.EndSignal( "OnDestroy" )

	OnThreadEnd(
		function() : ( relationships )
		{
			ClearFFAOwnedNPCRelationshipEntities( relationships )
		}
	)

	WaitForever()
}

function AreFFAOwnedNPCRelationshipsCurrent( owners, players )
{
	if ( !( "ffaOwnedNpcOwners" in level ) || !( "ffaRelationshipPlayers" in level ) )
		return false

	if ( level.ffaOwnedNpcOwners.len() != owners.len() || level.ffaRelationshipPlayers.len() != players.len() )
		return false

	foreach ( npc, owner in owners )
	{
		if ( !( npc in level.ffaOwnedNpcOwners ) || level.ffaOwnedNpcOwners[ npc ] != owner )
			return false
	}

	foreach ( player, present in players )
	{
		if ( !( player in level.ffaRelationshipPlayers ) )
			return false
	}

	return true
}

function UpdateFFAOwnedNPCRelationships()
{
	if ( !IsFFABased() )
		return

	local players = {}
	foreach ( player in GetPlayerArray() )
	{
		if ( IsValid( player ) && !player.IsDisconnected() )
			players[ player ] <- true
	}

	local owners = {}
	foreach ( npc in GetNPCArray() )
	{
		if ( !IsAlive( npc ) )
			continue

		local owner = GetEntityOwningPlayer( npc )
		if ( !IsValid( owner ) || !owner.IsPlayer() || owner.IsDisconnected() )
			continue

		owners[ npc ] <- owner
	}

	if ( AreFFAOwnedNPCRelationshipsCurrent( owners, players ) )
		return

	if ( "ffaOwnedNpcOwners" in level )
	{
		foreach ( npc, owner in level.ffaOwnedNpcOwners )
		{
			if ( IsValid_ThisFrame( npc ) )
				ClearFFAOwnedNPCRelationships( npc )
		}
	}

	foreach ( npc, owner in owners )
		ClearFFAOwnedNPCRelationships( npc )

	if ( "ffaOwnedNpcOwners" in level )
		level.ffaOwnedNpcOwners = owners
	else
		level.ffaOwnedNpcOwners <- owners

	if ( "ffaRelationshipPlayers" in level )
		level.ffaRelationshipPlayers = players
	else
		level.ffaRelationshipPlayers <- players

	foreach ( npc, owner in owners )
	{
		if ( !( "ffaAiRelationships" in npc.s ) )
		{
			npc.s.ffaAiRelationships <- []
			thread FFAOwnedNPCRelationshipLifetime( npc, npc.s.ffaAiRelationships )
		}

		foreach ( targetPlayer, present in players )
		{
			local disposition = targetPlayer == owner ? "D_LI" : "D_HT"
			npc.s.ffaAiRelationships.append(
				createAiRelationship( npc, targetPlayer, disposition, 0, 0 )
			)
		}

		foreach ( targetNPC, targetOwner in owners )
		{
			if ( targetNPC == npc )
				continue

			local disposition = targetOwner == owner ? "D_LI" : "D_HT"
			npc.s.ffaAiRelationships.append(
				createAiRelationship( npc, targetNPC, disposition, 0, 0 )
			)
		}
	}
}

function UpdateFFAAutoTitanRelationships()
{
	UpdateFFAOwnedNPCRelationships()
}

function FFAOwnedNPCRelationshipMonitor()
{
	while ( IsFFABased() )
	{
		UpdateFFAOwnedNPCRelationships()
		wait 0.5
	}
}

function AutoTitanDestroyedCheck( soul )
{
	local titan = soul.GetTitan()

	if ( !IsValid( titan ) )
		return

	if ( "guardModePoint" in titan.s )
	{
		if ( IsValid( titan.s.guardModePoint ) )
			titan.s.guardModePoint.Kill()
	}

	local player = soul.GetBossPlayer()
	if ( !IsValid( player ) )
		return

	if ( player.GetPetTitan() == titan )
		player.SetPetTitan( null )

	if ( IsFFABased() )
		UpdateFFAAutoTitanRelationships()

	if ( soul.IsEjecting() )
		return

	// has another titan?
	if ( GetPlayerTitanInMap( player ) )
		return

	if ( ( Riff_TitanAvailability() != eTitanAvailability.Default ) && ( !Riff_IsTitanAvailable( player ) ) )
		return

	thread PlayConversationToPlayer( "AutoTitanDestroyed", player )
}



//////////////////////////////////////////////////////////
function SetupNPC_TitanTitle( npcTitan, player )
{
	npcTitan.SetBossPlayer( player )


	printt("player.GetPetTitanMode() : ", player.GetPetTitanMode())

	switch ( player.GetPetTitanMode() )
	{
		case eNPCTitanMode.FOLLOW:
			npcTitan.Minimap_SetBossPlayerMaterial( "vgui/HUD/threathud_titan_friendlyself" )
			npcTitan.SetTitle("#NPC_AUTO_TITAN")
			break;

		//case eNPCTitanMode.ROAM:
			//break;

		case eNPCTitanMode.STAY:
			npcTitan.Minimap_SetBossPlayerMaterial( "vgui/HUD/threathud_titan_friendlyself_guard" )
			npcTitan.SetTitle("#NPC_AUTO_TITAN")
			break;
	}
}

function SetUpNPCTitanCurrentMode( player, mode )
{
	printt( "SetUpNPCTitanCurrentMode: ",mode )
	if( mode < eNPCTitanMode.FOLLOW || mode >= eNPCTitanMode.MODE_COUNT )
		return;

	local titan = player.GetPetTitan()
	if ( IsAlive( titan ) )
	{
		NPCTitanDisableCurrentMode( titan, player )

		printt( "SetUpNPCTitanCurrentMode: ",mode )
		player.SetPetTitanMode( mode )

		SetupNPC_TitanTitle( titan, player )
		NPCTitanEnableCurrentMode( titan, player )

		titan.Signal( "ChangedTitanMode" )
	}
}

//////////////////////////////////////////////////////////
function NPCTitanNextMode( npcTitan, player )
{
	NPCTitanDisableCurrentMode( npcTitan, player )

	local mode = player.GetPetTitanMode() + 1
	if ( mode == eNPCTitanMode.MODE_COUNT )
		mode = eNPCTitanMode.FOLLOW

	player.SetPetTitanMode( mode )
	npcTitan.Signal( "ChangedTitanMode" )

	SetupNPC_TitanTitle( npcTitan, player )
	NPCTitanEnableCurrentMode( npcTitan, player )
}

//////////////////////////////////////////////////////////
function NPCTitanDisableCurrentMode( npcTitan, player )
{
	switch ( player.GetPetTitanMode() )
	{
		case eNPCTitanMode.FOLLOW:
			npcTitan.DisableBehavior( "Follow" )
			break;

		//case eNPCTitanMode.ROAM:
		//	break;

		case eNPCTitanMode.STAY:
			npcTitan.DisableBehavior( "Assault" )
			break;
	}
}


//////////////////////////////////////////////////////////
function NPCTitanEnableCurrentMode( npcTitan, player )
{
	switch ( player.GetPetTitanMode() )
	{
		case eNPCTitanMode.FOLLOW:
			NPCTitanFollowPilotInit( npcTitan, player )
			break;

		//case eNPCTitanMode.ROAM:
		//	break;

		case eNPCTitanMode.STAY:
		{
			Assert( "guardModePoint" in npcTitan.s )
			npcTitan.s.guardModePoint.SetOrigin( npcTitan.GetOrigin() )

			local traceStart = player.EyePosition()
			local forward = player.EyeAngles().AnglesToForward()
			local traceEnd	= traceStart + ( forward * 12000 )

			local result = TraceLine( traceStart, traceEnd, player, TRACE_MASK_BLOCKLOS, TRACE_COLLISION_GROUP_NONE )

			local dir = result.endPos - npcTitan.EyePosition()

			// DebugDrawLine( result.endPos, npcTitan.EyePosition(), 255, 0, 0, true, 5 )

			local titanAngles;
			if ( dir.LengthSqr() > 100 )
				titanAngles = VectorToAngles( dir )
			else
				titanAngles = player.GetAngles()

			titanAngles.z = 0;

			npcTitan.s.guardModePoint.SetAngles( titanAngles )
			npcTitan.AssaultPointEnt( npcTitan.s.guardModePoint )
			break;
		}
	}
}


function AutoTitanChangedEnemy( titan )
{
	if ( !IsAlive( titan ) )
		return

	local enemy = titan.GetEnemy()

	if ( !IsAlive( enemy ) )
		return

	if ( !titan.CanSee( enemy ) )
		return

	local aliasPrefix, aliasSuffix
	if ( enemy.IsTitan() )
	{
		aliasPrefix = "autotitan"
		aliasSuffix = "_engaged_titan"
	}
	else
	if ( enemy.IsSoldier() )
	{
		aliasPrefix = "autotitan"
		aliasSuffix = "_engaged_grunt"
	}
	else
	if ( enemy.IsHuman() && enemy.IsPlayer() )
	{
		aliasPrefix = "autotitan"
		aliasSuffix = "_engaged_pilot"
	}

	if ( !aliasPrefix || !aliasSuffix  )
		return

	PlayAutoTitanConversation( titan, aliasPrefix, aliasSuffix )
}

function AutoTitanShouldSpeak( titan, owner, aliasSuffix )
{
	if ( IsForcedDialogueOnly ( owner ) )
		return false

	if ( "disableAutoTitanConversation" in titan.s )
	{
		return false
	}
	//Shut Auto Titans up when game isn't active anymore
	if ( GetGameState() >= eGameState.Postmatch )
	{
		return false
	}

	local owner

	if ( titan.IsPlayer() )
	{
		owner = titan
	}
	else
	{
		owner = GetPetTitanOwner( titan )
		if ( !IsValid( owner ) )
			return
	}

	if ( owner.s.autoTitanLastEngageCallout == aliasSuffix )
	{
		// just did this line, so significant time has to pass before we will use it again
		return Time() > owner.s.autoTitanLastEngageCalloutTime + 28
	}

	// this is a new line, so just make sure we haven't spoken too recently
	return Time() > owner.s.autoTitanLastEngageCalloutTime + 7
}

function PlayAutoTitanConversation( titan, aliasPrefix, aliasSuffix )
{
	local owner

	if ( titan.IsPlayer() )
	{
		owner = titan
	}
	else
	{
		owner = GetPetTitanOwner( titan )
		if ( !IsValid( owner ) )
			return
	}

	if ( !AutoTitanShouldSpeak( titan, owner, aliasSuffix ) ) //Only use the suffix since that's the distinguishing part of the alias, i.e. "engage_titans"
		return

	owner.s.autoTitanLastEngageCalloutTime = Time()
	owner.s.autoTitanLastEngageCallout = aliasSuffix //Only use the suffix since that's the distinguishing part of the alias, i.e. "engage_titans"

	local soundAlias = GenerateTitanOSAlias( owner, aliasPrefix, aliasSuffix )
	//printt( "Attempting to play AutoTitanConversation: " + soundAlias )

	local conversationID = GetConversationIndex( soundAlias )
	Remote.CallFunction_Replay( owner, "ServerCallback_PlayConversation", conversationID )
}


function SetupFollowTitan( npcTitan, player )
{
	//npcTitan.SetUsableByGroup( "" )
	SoulBecomesOwnedByPlayer( npcTitan.GetTitanSoul(), player )

	NPCTitanFollowPilotInit( npcTitan, player )
	if ( "guardModePoint" in npcTitan.s && IsValid( npcTitan.s.guardModePoint ) )
	{
		npcTitan.s.guardModePoint.Kill()
		delete npcTitan.s.guardModePoint
	}

	NPCTitanGuardModeInit( npcTitan )

	npcTitan.SetEnemyChangeCallback( "AutoTitanChangedEnemy" )

	NPCTitanEnableCurrentMode( npcTitan, player )

	if ( PlayerHasPassive( player, PAS_ENHANCED_TITAN_AI ) )
	{
		npcTitan.kv.WeaponProficiency = 4
	}

	npcTitan.GetNewEnemyFromSound( true )
	UpdateEnemyMemoryFromTeammates( npcTitan )

	SetPlayerPetTitan( player, npcTitan )

	SetupNPC_TitanTitle( npcTitan, player )

	thread TitanNPC_Think( npcTitan )

	npcTitan.UnsetUsable()
}


function FreeAutoTitan( npcTitan )
{
	if ( "guardModePoint" in npcTitan.s && IsValid( npcTitan.s.guardModePoint ) )
	{
		npcTitan.s.guardModePoint.Kill()
		//delete npcTitan.s.guardModePoint
	}

	//npcTitan.SetEnemyChangeCallback( "" )

	local bossPlayer = npcTitan.GetBossPlayer()

	if ( !IsValid( bossPlayer ) )
		return

	bossPlayer.SetPetTitan( null )

	local soul = npcTitan.GetTitanSoul()

	npcTitan.ClearBossPlayer()
	soul.ClearBossPlayer()

	if ( IsFFABased() )
		UpdateFFAAutoTitanRelationships()

	npcTitan.SetTitle( "" )
	npcTitan.SetShortTitle( "" )

	npcTitan.Signal( "TitanStopsThinking" )
	npcTitan.UnsetUsable()

	thread TitanKneel( npcTitan )
}


//////////////////////////////////////////////////////////
function SetupAutoTitan( npcTitan, player )
{
	npcTitan.SetUsePrompts( "#HOLD_TO_EMBARK", "#PRESS_TO_EMBARK" )
	npcTitan.SetUsableByGroup( "owner pilot" )

	NPCTitanFollowPilotInit( npcTitan, player )
	if ( "guardModePoint" in npcTitan.s && IsValid( npcTitan.s.guardModePoint ) )
	{
		npcTitan.s.guardModePoint.Kill()
		delete npcTitan.s.guardModePoint
	}

	NPCTitanGuardModeInit( npcTitan )

	npcTitan.SetEnemyChangeCallback( "AutoTitanChangedEnemy" )

	NPCTitanEnableCurrentMode( npcTitan, player )

	if ( PlayerHasPassive( player, PAS_ENHANCED_TITAN_AI ) )
	{
		npcTitan.kv.WeaponProficiency = 4
	}

	npcTitan.GetNewEnemyFromSound( true )
	UpdateEnemyMemoryFromTeammates( npcTitan )

	SetPlayerPetTitan( player, npcTitan )

	SetupNPC_TitanTitle( npcTitan, player )
}

function SetPlayerPetTitan( player, npcTitan )
{
	if ( npcTitan == player.GetPetTitan() )
		return

	local previousOwner = GetPetTitanOwner( npcTitan )
	if ( IsValid( previousOwner ) )
	{
		previousOwner.SetPetTitan( null )
	}

	if ( IsAlive( player.GetPetTitan() ) )
	{
		// kill old pet titan
		player.GetPetTitan().Die( null, null, { scriptType = DF_INSTANT, damageSourceId = eDamageSourceId.suicide } )
	}

	player.SetPetTitan( npcTitan )
	npcTitan.SetTeam( player.GetTeam() )

	if ( IsFFABased() )
		UpdateFFAAutoTitanRelationships()

	//npcTitan.SetTitle( "#NPC_AUTO_TITAN" )
}


//////////////////////////////////////////////////////////
function NPCTitanFollowPilotInit( npcTitan, player )
{
	npcTitan.InitFollowBehavior( player, AIF_TITAN_FOLLOW_PILOT )
	npcTitan.EnableBehavior( "Follow" )
}

//////////////////////////////////////////////////////////
function NPCTitanGuardModeInit( npcTitan )
{
	local point = CreateEntity( "assault_assaultpoint" )

	point.kv.allowdiversionradius = 200
	point.kv.allowdiversion = 0
	point.kv.faceAssaultPointAngles = 1
	point.kv.assaulttolerance = 120
	point.kv.nevertimeout = 1
	point.kv.strict = 1
	point.kv.forcecrouch = 0
	point.kv.spawnflags = 0
	point.kv.clearoncontact = 0
	point.kv.assaulttimeout = 3.0
	point.kv.arrivaltolerance = 350

	npcTitan.s.guardModePoint = point
}

//////////////////////////////////////////////////////////
function NPCTitanInitModeOnPlayerRespawn( player )
{
	if ( IsValid( player.GetPetTitan() ) )
	{
		local titan = player.GetPetTitan()

		switch ( player.GetPetTitanMode() )
		{
			case eNPCTitanMode.FOLLOW:
				NPCTitanFollowPilotInit( titan, player )
				break;

			default:
				// nothing to do for other modes
				break;
		}
	}
}


/*
//////////////////////////////////////////////////////////
function OnPlayerDisconnectOrTeamChange( npcTitan, player )
{
	npcTitan.EndSignal( "OnDestroy" )
	WaitSignal( player, "Disconnected", "TeamChange" )

	npcTitan.TakeDamage( npcTitan.GetMaxHealth(), null, null, { forceKill = true, melee = false, damageSourceId = eDamageSourceId.team_switch } )
}
*/


//////////////////////////////////////////////////////////
function CodeCallback_PlayerRequestClimbInNPCTitan( npcTitan, player )
{
}


//////////////////////////////////////////////////////////
function CreateSpawnNPCTitanTemplate( team, settings )
{
	local table = {}
	table.angles    <- null
	table.origin    <- null
	table.model     <- null
	table.team      <- null
	table.health    <- null
	table.maxHealth <- null
	table.noSoul    <- null
	table.settings  <- null
	table.hidden    <- null
	table.skin      <- null
	table.weapon	<- null
	table.weaponMod <- null
	table.title		<- null
	table.decal 	<- null

	SetModelSkinFromSettings( table, settings, team ) // Use the table-populating function
	table.team      = team
	table.settings  = settings

	return table
}

function CreateDefaultNPCTitanTemplate( team )
{
	local settings 	= null
	local table 	= CreateSpawnNPCTitanTemplate( team, settings )
	table.health 	= 5000
	table.maxHealth	= table.health
	table.weapon 	= "mp_titanweapon_xo16"

	return table
}

//////////////////////////////////////////////////////////
function CreateNPCTitanForPlayer( player, origin, angles, delayedCreation = false )
{
	local team = player.GetTeam()
	local settings = GetTitanForPlayer( player )

	Assert( settings != null, "No titan data for " + player )

	local table = 	CreateSpawnNPCTitanTemplate( team, settings )
	table.angles	<- angles
	table.origin    <- origin
	table.delayedCreation <- delayedCreation

	SetModelSkinAndHealthOnNPCTitanTable( table, settings, team )

	local npcTitan = SpawnNPCTitan( table )
	local soul = npcTitan.GetTitanSoul()


	soul.SetSoulOwner( npcTitan )
	soul.lastOwner = player
	SoulBecomesOwnedByPlayer( soul, player )
	SetupAutoTitan( npcTitan, player )

	if (!delayedCreation)
		GiveTitanWeaponsForPlayer( player, npcTitan )

	SetTitanOSForPlayer( player )

	if ( !IsTrainingLevel())
		SetDecalForTitan( player )
	// start a new titan building when the current titan dies
	AddSoulDeathFunc( UpdateSoulDeath )

	return npcTitan
}

function UpdateSoulDeath( soul )
{
	printt("call UpdateSoulDeath")
	local player = soul.GetBossPlayer()

	if ( !IsValid( player ) )
		return

	player.SetTitanDeployed( false )

	if( !player.IsTitan() )
		StartTitanBuildProgress( player )

	player.OnDestroyTitan()

	// Nexon clears the objective when doing this because they used the objective system
	// To show people how to deploy their titan etc
	// We dont use any of that, so getting rid of this
	//ClearPlayerActiveObjective( player )
}


//////////////////////////////////////////////////////////
function CreateNPCTitanFromSettings( settings, team, origin, angles, noSoul = false, hidden = false )
{
	local table = CreateSpawnNPCTitanTemplate( team, settings )
	table.angles	<- angles
	table.origin    <- origin
	table.noSoul    <- noSoul
	table.hidden    <- hidden

	SetModelSkinAndHealthOnNPCTitanTable( table, settings, team )

	local titan = SpawnNPCTitan( table )
	return titan
}

// Populates model and skin fields within a table based on settings and team
function SetModelSkinFromSettings( table, settings, team )
{
	if ( settings && GetPlayerSettingsFieldForClassName( settings, team == TEAM_MILITIA ? "bodymodel_militia" : "bodymodel_imc" ) != "" )
		table.model  = GetPlayerSettingsFieldForClassName( settings, team == TEAM_MILITIA ? "bodymodel_militia" : "bodymodel_imc" )
	else
		table.model = ATLAS_MODEL
	table.skin = team == TEAM_MILITIA ? 1 : 0

}

// Applies model and skin directly to an entity based on settings and team
function ApplyModelSkinToEntity( entity, settings, team )
{
	if ( !IsValid( entity ) ) return

	local modelName
	if ( settings )
		modelName = GetPlayerSettingsFieldForClassName( settings, team == TEAM_MILITIA ? "bodymodel_militia" : "bodymodel_imc" )

	if ( modelName && modelName != "" )
	{
		entity.SetModel( modelName )

		local skin = team == TEAM_MILITIA ? 1 : 0

		entity.SetSkin( skin )
		printt("[ApplyModelSkinToEntity] Set model '" + modelName + "' and skin '" + skin + "' for team " + team + " on entity " + entity)
	}
	else
	{
		printt("[ApplyModelSkinToEntity] Warning: Could not determine model for settings '" + settings + "' and team " + team)
	}
}


//////////////////////////////////////////////////////////
function SetModelSkinAndHealthOnNPCTitanTable( table, settings, team )
{
	SetModelSkinFromSettings( table, settings, team ) // Use the table-populating function

	table.health    = GetPlayerSettingsFieldForClassName_Health( settings )
	table.maxHealth = table.health
}


//////////////////////////////////////////////////////////
function SpawnNPCTitan( table )
{
	local angles	 = table.angles
	local origin     = table.origin
	local model      = table.model
	local team       = table.team
	local health     = table.health
	local maxHealth  = table.maxHealth
	local noSoul     = table.noSoul
	local hidden 	 = table.hidden
	local settings   = table.settings
	local skin       = table.skin
	local weapon 	 = table.weapon
	local decal      = table.decal

	if ( !settings )
		settings = "titan_atlas"

	local npcTitan

	npcTitan = CreateEntity( "npc_titan" )
	npcTitan.kv.spawnflags = 131072 | 512 | 4 // don't drop grenade, fall to ground, fade corpse
	npcTitan.kv.alwaysalert = 1
	npcTitan.kv.reactChance = 100

	if ( health == null )
	{
		health = GetPlayerSettingsFieldForClassName_Health( settings )
		maxHealth = health
	}

	npcTitan.kv.health = health
	npcTitan.kv.max_health = maxHealth
	npcTitan.kv.physdamagescale = 1.0
	npcTitan.kv.NumGrenades = 0
	npcTitan.kv.alwaysalert = 1
	npcTitan.kv.reactChance = 0
	npcTitan.kv.teamnumber = team
	npcTitan.kv.maxEnemyDist = 16000
	npcTitan.SetTeam( team )
	SetTitanAccuracyAndProficiency( npcTitan, Riff_AILethality() )

	npcTitan.SetModel( model )
	npcTitan.SetSkin( skin )

	if ( hidden	)
	{
		npcTitan.MakeInvisible()

		//npcTitan.Hide()
        //
		//// hack hide() should be enough
		//npcTitan.kv.rendermode = 3
		//npcTitan.kv.renderamt = 0
	}

	npcTitan.SetOrigin( origin )
	npcTitan.SetAngles( angles )

	npcTitan.s.spawnWithoutSoul <- false

	npcTitan.s.titanSettings <- settings
	npcTitan.s.guardModePoint <- null

	DispatchSpawn( npcTitan, true )

	npcTitan.SetAllowJump( false )	// need to setup traverse animations
	npcTitan.StayPut( true )
	npcTitan.SetAISettings( "titan" )
	npcTitan.SetEngagementDistVsStrong( 0, 4000 )

	ApplyTitanColor(npcTitan, settings)

	if (table.weapon)
	{
		if(table.weaponMod)
			npcTitan.GiveWeapon(table.weapon, table.weaponMod)
		else
			npcTitan.GiveWeapon(table.weapon)
	}

	if (table.title)
	{
		npcTitan.SetTitle( table.title )
		npcTitan.SetShortTitle( table.title )
	}

	return npcTitan
}

function SetTitanAccuracyAndProficiency( npcTitan, lethality )
{
	local accuracyMultiplier = 1.0
	local weaponProficiency = 3

	//only reduce enemy titans
	if ( GAMETYPE == COOPERATIVE && lethality != eAILethality.Default && npcTitan.GetTeam() == TEAM_IMC )
	{
		switch ( lethality )
		{
			case eAILethality.TD_Low:
				accuracyMultiplier = 0.75
				weaponProficiency = 1
				break

			case eAILethality.TD_Medium:
				accuracyMultiplier = 0.75
				weaponProficiency = 2
				break
		}
	}

	npcTitan.kv.AccuracyMultiplier = accuracyMultiplier
	npcTitan.kv.WeaponProficiency = weaponProficiency
}
Globalize( SetTitanAccuracyAndProficiency )


//////////////////////////////////////////////////////////
function TitanEyeGlow( titan )
{
	local camera_eye_color = "255 128 64 255"  //was 255 255 128 (yellow)

	//warning light
	local env_sprite = CreateEntity( "env_sprite" )
//	env_sprite.SetOrigin( rocket_pod_origin )
//	titan.GetAttachmentOrigin( titan.LookupAttachment( "CAMERA_EYE" ) )
//	titan.s.laserScanAttachPoint <- "CAMERA_EYE"
	//env_sprite.SetParent( titan, "CAMERA_EYE_FRONT" )
	env_sprite.SetParent( titan, "CAMERA_EYE" )
	env_sprite.kv.rendermode = 5
	env_sprite.kv.rendercolor = "255 128 64 255"  //orange
//	env_sprite.kv.rendercolor = camera_eye_color //bright yellow
	env_sprite.kv.model = "sprites/glow_05.vmt"
	env_sprite.kv.scale = "0.1"
	env_sprite.kv.GlowProxySize = 16.0
	env_sprite.kv.HDRColorScale = 1.0
	DispatchSpawn( env_sprite, false )
	if( !("eye_glow" in titan.s ) )
		titan.s.eye_glow <- env_sprite
	else
		titan.s.eye_glow = env_sprite
}


//////////////////////////////////////////////////////////
function TitanLaserScan_Cleanup( titan )
{
	titan.Signal( "laserscan_off" )

	foreach( thing in titan.s.laserArray )
		thing.Kill()
	foreach( thing in titan.s.laserTargetArray )
		thing.Kill()

	titan.s.laserscanSfxEmitter.Kill()
	titan.s.laserscanTargetSfxEmitter.Kill()
}


// The buggy copies a normal (not Turbo Drop) titanfall: DropReplacementTitan plays HOTDROP_TURBO_ANIM, read here from
// ATLAS_MODEL (starts 10,679 units up, "second_stage" at 3.0 s, "titan_impact" at 5.03 s), with
// SuperHotDropReplacementTitan's sounds: the turbo begin sound at the start and the landing sound at "second_stage".
// Seconds between the fall path's samples of the animation's OFFSET attachment.
const TRAILER_BUGGY_PATH_STEP = 0.05
// The titan hotdrop's trail effect (HOTDROP_TRAIL_FX of mp/_titan_hotdrop.nut, which precaches it).
const TRAILER_BUGGY_TRAIL_FX = "hotdrop_hld_warp"
// Radius of the impact's physics push, as OnHotdropImpact.
const TRAILER_BUGGY_PUSH_RADIUS = 512

// Dev menu "Trailer Titan Drop": hotdrops the HL2 buggy onto the crosshair spot. SpawnBuggyAtCrosshair comes from
// the hl2_content addon (scripts/vscripts/autorun/sv_hl2_buggy.nut).
function ClientCommand_TrailerTitanDrop( player )
{
	if ( !( "SpawnBuggyAtCrosshair" in getroottable() ) )
		throw "TrailerTitanDrop: SpawnBuggyAtCrosshair is not loaded; enable the hl2_content addon"

	thread HotDropBuggyForTrailer( player )
	return true
}

// The titan hotdrop's fall, sounds, trail and impact (SuperHotDrop, OnHotdropImpact): the buggy has no hotdrop
// animation, so a mover carries it along the titan animation's path, and it is released to physics at the impact.
function HotDropBuggyForTrailer( player )
{
	local buggy = SpawnBuggyAtCrosshair( player )
	// Like the titan's hotdrop: nobody gets in before it lands. SpawnBuggyAtCrosshair left it unlocked and usable.
	buggy.UnsetUsable()
	local landing = buggy.GetOrigin()
	local drop = GetTrailerBuggyDropPath( landing, buggy.GetAngles() )
	local start = drop.path[0]

	local mover = CreateScriptMover( null, start, buggy.GetAngles() )
	buggy.SetOrigin( start )
	buggy.SetParent( mover )

	local trail = CreateEntity( "info_particle_system" )
	trail.kv.effect_name = TRAILER_BUGGY_TRAIL_FX
	trail.kv.start_active = 1
	DispatchSpawn( trail )
	trail.SetOrigin( start )
	trail.SetParent( buggy )

	OnThreadEnd(
		function() : ( buggy, mover, trail )
		{
			if ( IsValid( buggy ) )
				buggy.ClearParent()
			if ( IsValid( mover ) )
				mover.Kill()
			if ( IsValid( trail ) )
				trail.Kill()
		}
	)
	buggy.EndSignal( "OnDestroy" )

	EmitDifferentSoundsAtPositionForPlayerAndWorld( "titan_hot_drop_turbo_begin", "titan_hot_drop_turbo_begin_3P", landing, player )
	// Each frame aims the mover at the next path sample by the clock: a 'wait' lasts at least one server frame,
	// so counting waits would stretch the fall.
	local startTime = Time()
	local landingSoundPlayed = false
	while ( true )
	{
		local elapsed = Time() - startTime
		if ( !landingSoundPlayed && elapsed >= drop.secondStageTime )
		{
			EmitDifferentSoundsAtPositionForPlayerAndWorld( "titan_drop_pod_turbo_landing", "titan_drop_pod_turbo_landing_3P", landing, player )
			landingSoundPlayed = true
		}

		local sampleIndex = ( elapsed / TRAILER_BUGGY_PATH_STEP ).tointeger() + 1
		if ( sampleIndex >= drop.path.len() )
			break

		mover.MoveTo( drop.path[ sampleIndex ], sampleIndex * TRAILER_BUGGY_PATH_STEP - elapsed )
		wait 0
	}

	buggy.ClearParent()
	buggy.Fire( "Unlock" )
	buggy.SetUsable()
	CreateExplosion( landing, 400, 23000, TITANFALL_INNER_RADIUS, TITANFALL_OUTER_RADIUS, player, 0, null, eDamageSourceId.titan_fall, false, HOTDROP_IMPACT_FX_TABLE, true )
	CreateShake( landing, 16, 150, 2, 1500 )
	// Force only, players pushed, radial, line of sight tested (OnHotdropImpact's flags).
	CreatePhysExplosion( landing + Vector( 0, 0, 10 ), TRAILER_BUGGY_PUSH_RADIUS, "large", 15 )
}

// Where the titanfall animation puts its OFFSET attachment every TRAILER_BUGGY_PATH_STEP seconds up to the impact,
// moved so that the impact lands on 'landing', and the time of its "second_stage" event.
function GetTrailerBuggyDropPath( landing, angles )
{
	local dummy = CreatePropDynamic( ATLAS_MODEL, landing, angles )
	local impactTime = GetHotDropImpactTime( dummy, HOTDROP_TURBO_ANIM )
	local secondStageFrac = dummy.GetScriptedAnimEventCycleFrac( HOTDROP_TURBO_ANIM, "second_stage" )
	Assert( secondStageFrac > -1, "No event second_stage in " + HOTDROP_TURBO_ANIM )
	local impact = dummy.Anim_GetAttachmentAtTime( HOTDROP_TURBO_ANIM, "OFFSET", impactTime ).position

	local path = []
	for ( local time = 0.0; time < impactTime; time += TRAILER_BUGGY_PATH_STEP )
		path.append( landing + dummy.Anim_GetAttachmentAtTime( HOTDROP_TURBO_ANIM, "OFFSET", time ).position - impact )
	path.append( landing )

	local result = { path = path, secondStageTime = secondStageFrac * dummy.GetSequenceDuration( HOTDROP_TURBO_ANIM ) }
	dummy.Destroy()
	return result
}
