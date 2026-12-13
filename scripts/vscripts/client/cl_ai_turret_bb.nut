
const RED_GLOW = "runway_light_red_2"
const BLUE_GLOW = "runway_light_blue_2"

function main()
{
	PrecacheParticleSystem( RED_GLOW )
	PrecacheParticleSystem( BLUE_GLOW )

	Globalize( ServerCallback_BBTurretRefresh )

	AddCreateCallback( "npc_turret_mega_bb", CreateCallback_BBTurret )

	// A bomb site's turret is linked to the site's panel, which has screens of its own: the stock handling of a turret's
	// control panel (TurretPanelChanged in cl_ai_turret.nut puts a turret screen on it) is not for these turrets.
	file.stockTurretPanelChanged <- getroottable().ClientCodeCallback_TurretPanelChanged
	getroottable().ClientCodeCallback_TurretPanelChanged = BBTurretPanelChanged
}

function BBTurretPanelChanged( turret )
{
	if ( IsValid( turret ) && turret.GetSignifierName() == "npc_turret_mega_bb" )
		return

	file.stockTurretPanelChanged.call( getroottable(), turret )
}

function CreateCallback_BBTurret( turret, isRecreate )
{
	turret.s.heavy <- true
	turret.s.turretFriendly <- null
	turret.s.particleEffects <- []
	UpdateParticleSystem( turret )
}

function ServerCallback_BBTurretRefresh( turretEHandle )
{
	local turret = GetEntityFromEncodedEHandle( turretEHandle )
	if ( !IsValid( turret ) )
		return

	UpdateParticleSystem( turret )
}

//////////////////////////////////////////////////////////////////////
function UpdateParticleSystem( turret )
{
	printt("[LJS] call UpdateParticleSystem")
	local turretFriendly = false
	local player = GetLocalViewPlayer()

	if ( turret.GetTeam() == TEAM_UNASSIGNED || !IsAlive( turret ) )
	{
		printt("[LJS] effect Stop")
		StopTurretParticleEffects( turret )
		return
	}

	if ( ShouldPreventFriendlyFire( turret, player ) )
		turretFriendly = true

	if ( turretFriendly == turret.s.turretFriendly )
		return

	turret.s.turretFriendly = turretFriendly
	StopTurretParticleEffects( turret )

	printt("[LJS] Set Effect")
	local fxID
	if ( turretFriendly )
		fxID = GetParticleSystemIndex( BLUE_GLOW )
	else
		fxID = GetParticleSystemIndex( RED_GLOW )

	if ( turret.s.heavy )
	{
		local tag1ID = turret.LookupAttachment( "glow1" )
		local tag2ID = turret.LookupAttachment( "glow2" )

		if ( tag1ID )
			turret.s.particleEffects.append( PlayFXOnTag( turret, fxID, tag1ID ) )

		if ( tag2ID )
			turret.s.particleEffects.append( PlayFXOnTag( turret, fxID, tag2ID ) )
	}
	else
	{
		local tag1ID = turret.LookupAttachment( "camera_glow" )

		if ( tag1ID )
			turret.s.particleEffects.append( PlayFXOnTag( turret, fxID, tag1ID ) )
	}
}

function StopTurretParticleEffects( turret )
{
	foreach( particle in turret.s.particleEffects )
	{
		if ( EffectDoesExist( particle ) )
			EffectStop( particle, true, false )
	}
	turret.s.particleEffects.clear()

	turret.s.turretFriendly = null
}