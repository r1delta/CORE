// Survival: the ability of a player on the Spectre team to take over an AI Spectre of his team. The player moves into the
// Spectre he looks at, with its model and its health and with fresh weapons, and that Spectre is removed.
// The cooldown is Titanfall Online's TRANSFER_COOL_TIME, 10 seconds, whose check was commented out there. It is the
// weapon's fire_rate ( 1 / 10 ), so the HUD shows it recharging. As in Titanfall Online it only counts after a transfer:
// a use that finds no Spectre gives the ability back at once.

const TRANSFER_RANGE = 3000			// how far away the Spectre can be
const TRANSFER_VIEW_ANGLE = 20		// how many degrees off the crosshair the Spectre can be

function OnWeaponPrimaryAttack( attackParams )
{
	if ( !IsServer() )
		return 1

	// the mode script has the functions and the level variables used below
	if ( GAMETYPE != SURVIVAL )
		return 1

	local player = self.GetWeaponOwner()
	if ( !IsAlive( player ) || !player.IsPlayer() || player.IsTitan() )
		return TransferFailed()

	local target = GetTransferTarget( player )
	if ( target == null )
		return TransferFailed()

	print_digm( "target = " + target.GetName() + " EntIndex = " + target.GetEntIndex() )
	CopyTargetDatas( player, target )

	return 1
}

// A use without a transfer does not start the cooldown. The weapon sets its next attack time after this attack returns,
// so that is undone a frame later.
function TransferFailed()
{
	thread ClearTransferCooldown( self )
	return 1
}

function ClearTransferCooldown( weapon )
{
	weapon.EndSignal( "OnDestroy" )
	wait 0
	weapon.SetNextAttackAllowedTime( Time() )
}

// Titanfall Online's player.GetTransferTarget_Native(): the living AI Spectre of the player's team closest to his
// crosshair, no further than TRANSFER_RANGE, no more than TRANSFER_VIEW_ANGLE off the crosshair and in sight.
// null if there is none.
function GetTransferTarget( player )
{
	local eyePosition = player.EyePosition()
	local viewVector = player.GetViewVector()
	local bestTarget = null
	local bestDot = deg_cos( TRANSFER_VIEW_ANGLE )

	foreach ( spectre in GetNPCArrayEx( "npc_spectre", player.GetTeam(), eyePosition, TRANSFER_RANGE ) )
	{
		if ( !IsAlive( spectre ) )
			continue

		// still in its drop pod
		if ( spectre.GetParent() != null )
			continue

		local targetPosition = spectre.GetWorldSpaceCenter()
		local toTarget = targetPosition - eyePosition
		toTarget.Norm()

		local dot = toTarget.Dot( viewVector )
		if ( dot < bestDot )
			continue

		local trace = TraceLine( eyePosition, targetPosition, [ player, spectre ], TRACE_MASK_BLOCKLOS, TRACE_COLLISION_GROUP_NONE )
		if ( trace.fraction < 1.0 )
			continue

		bestDot = dot
		bestTarget = spectre
	}

	return bestTarget
}

function CopyTargetDatas( player, target )
{
	// the two swap places. Titanfall Online moved them with Teleport_Native.
	local PlayerPos = player.GetOrigin()
	local PlayerAngle = player.GetAngles()
	local TargetPos = target.GetOrigin()
	local TargetAngle = target.GetAngles()

	target.SetOrigin( PlayerPos )
	target.SetAngles( PlayerAngle )

	player.SetOrigin( TargetPos )
	player.SetAngles( TargetAngle )
	player.SetVelocity( Vector( 0, 0, 0 ) )

	// the abilities stay: given again, they would come back without their cooldowns
	GiveSpectreMainWeapons( player )

	local PlayerModel = player.GetModelName()
	player.SetModel( target.GetModelName() )

	// an upgraded Spectre is not slowed down, see UpgradeSpectre
	if ( level.SpectreAddedHP > 0 )
		SetMoveSpeedScaleAdd( player, 0 )

	player.SetMaxHealth( target.GetMaxHealth() )
	player.SetHealth( target.GetHealth() )

	target.SetModel( PlayerModel )
	target.Kill()
}
