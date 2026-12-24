function main()
{
	Globalize( MarvinGibExplode )
}

function MarvinGibExplode( victim, modelName, attackDir, onFire )
{
	local minSpec = GetCPULevel() == CPU_LEVEL_MINSPEC

	local isShooter = victim.GetBodyGroupState( victim.FindBodyGroup( "head" ) ) == 1
	local isFireFighter = victim.GetBodyGroupState( victim.FindBodyGroup( "firefighter" ) ) == 1

	local skin = 0
	if ( isShooter )
		skin = 1
	else if ( isFireFighter )
		skin = 2

	local gibLegLeft = "models/robots/marvin/marvin_gib_leg_l.mdl"
	local gibLegRight = "models/robots/marvin/marvin_gib_leg_r.mdl"
   	local gibArmLeft = "models/robots/marvin/marvin_gib_arm_l.mdl"
    local gibArmRight = "models/robots/marvin/marvin_gib_arm_r.mdl"

    local attachIDchest = victim.LookupAttachment( "chest" )

    local attachIDleftarm = victim.LookupAttachment( "left_arm" )
    local attachIDrightarm = victim.LookupAttachment( "right_arm" )
    local attachIDleftleg = victim.LookupAttachment( "left_leg" )
    local attachIDrightleg = victim.LookupAttachment( "right_leg" )

	local posTorso = victim.GetAttachmentOrigin( attachIDchest )
	local posArmLeft = victim.GetAttachmentOrigin( attachIDleftarm )
	local posArmRight = victim.GetAttachmentOrigin( attachIDrightarm )
	local posLegLeft =  victim.GetAttachmentOrigin( attachIDleftleg )
	local posLegRight = victim.GetAttachmentOrigin( attachIDrightleg )

	local angArmLeft = victim.GetAttachmentAngles( attachIDleftarm )
	local angArmRight = victim.GetAttachmentAngles( attachIDrightarm )
	local angLegLeft =  victim.GetAttachmentAngles( attachIDleftleg )
	local angLegRight = victim.GetAttachmentAngles( attachIDrightleg )

/////////////////////////////////////////////////////////////////////////////////////////////////

	local gibFootLeft = "models/robots/marvin/marvin_gib_foot_l.mdl"
	local gibFootRight = "models/robots/marvin/marvin_gib_foot_r.mdl"
	local gibChest = "models/robots/marvin/marvin_gib_chest.mdl"
	local gibHead = "models/robots/marvin/marvin_gib_head.mdl"
	if ( isShooter )
		gibHead = "models/robots/marvin/marvin_gib_head_shooter.mdl"
	local gibCamera = "models/robots/marvin/marvin_gib_worker_camera.mdl"

    local attachIDleftfoot = victim.LookupAttachment( "foot_L_sole" )
    local attachIDrightfoot = victim.LookupAttachment( "foot_R_sole" )
    local attachIDhead = victim.LookupAttachment( "head" )
	local attachIDcamera = victim.LookupAttachment( "shoulder_camera" )

	local posFootLeft =  victim.GetAttachmentOrigin( attachIDleftfoot )
	local posFootRight = victim.GetAttachmentOrigin( attachIDrightfoot )
	local posHead =  victim.GetAttachmentOrigin( attachIDhead )
	local posCamera =  victim.GetAttachmentOrigin( attachIDcamera )

	local angFootLeft =  victim.GetAttachmentAngles( attachIDleftfoot )
	local angFootRight = victim.GetAttachmentAngles( attachIDrightfoot )
	local angChest =  victim.GetAttachmentAngles( attachIDchest )
	local angHead =  victim.GetAttachmentAngles( attachIDhead )
	local angCamera =  victim.GetAttachmentAngles( attachIDcamera )

/////////////////////////////////////////////////////////////////////////////////////////////////

	attackDir.Normalize()

	local angularVel = Vector( 0, 0, 0 )
	local lifeTime = GetConVarFloat( "cl_gib_lifetime" )
	local flingDir = attackDir * RandomInt( 200, 800 )
	local particleAttachID = attachIDchest

	local gib

	if ( !minSpec )
	{
		//left arm
		gib = CreateClientsideGib( gibArmLeft, posArmLeft, angArmLeft, flingDir, angularVel, lifeTime, 1024, 512 )
		if ( gib )
		{
			gib.SetSkin( skin )
			if ( isFireFighter )
				gib.SetBodygroup( 1, 1 )
		}

		//right arm
		flingDir = attackDir * RandomInt( 200, 800 )
		gib = CreateClientsideGib( gibArmRight, posArmRight, angArmRight, flingDir, angularVel, lifeTime, 1024, 512 )
		if ( gib )
		{
			gib.SetSkin( skin )
			if ( isFireFighter )
				gib.SetBodygroup( 1, 1 )
		}

		//left leg
		flingDir = attackDir * RandomInt( 200, 800 )
		gib = CreateClientsideGib( gibLegLeft, posLegLeft, angLegLeft, flingDir, angularVel, lifeTime, 1024, 512 )
		if ( gib )
			gib.SetSkin( skin )

		//right leg
		flingDir = attackDir * RandomInt( 200, 800 )
		gib = CreateClientsideGib( gibLegRight, posLegRight, angLegRight, flingDir, angularVel, lifeTime, 1024, 512 )
		if ( gib )
			gib.SetSkin( skin )

/////////////////////////////////////////////////////

		//left foot
		flingDir = attackDir * RandomInt( 200, 800 )
		gib = CreateClientsideGib( gibFootLeft, posFootLeft, angFootLeft, flingDir, angularVel, lifeTime, 1024, 512 )
		if ( gib )
			gib.SetSkin( skin )

		//right foot
		flingDir = attackDir * RandomInt( 200, 800 )
		gib = CreateClientsideGib( gibFootRight, posFootRight, angFootRight, flingDir, angularVel, lifeTime, 1024, 512 )
		if ( gib )
			gib.SetSkin( skin )

		//chest
		flingDir = attackDir * RandomInt( 200, 800 )
		gib = CreateClientsideGib( gibChest, posTorso, angChest, flingDir, angularVel, lifeTime, 1024, 512 )
		if ( gib )
		{
			gib.SetSkin( skin )
			if ( isFireFighter )
				gib.SetBodygroup( 1, 1 )
		}

		//head
		flingDir = attackDir * RandomInt( 200, 800 )
		gib = CreateClientsideGib( gibHead, posHead, angHead, flingDir, angularVel, lifeTime, 1024, 512 )
		if ( gib )
			gib.SetSkin( skin )

		if ( !isFireFighter )
		{
			//camera
			flingDir = attackDir * RandomInt( 200, 800 )
			gib = CreateClientsideGib( gibCamera, posHead, angHead, flingDir, angularVel, lifeTime, 1024, 512 )
			if ( gib )
				gib.SetSkin( skin )
		}
	}

	local fxID = StartParticleEffectOnEntity( victim, GetParticleSystemIndex( "P_exp_spectre_death" ), FX_PATTACH_POINT_FOLLOW, particleAttachID )
	EffectSetControlPointVector( fxID, 1, flingDir )

	EmitSoundAtPosition( posTorso, "Explo_Spectre" )
	return true
}

main()
