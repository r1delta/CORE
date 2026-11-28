// Survival: the ability of a player on the Spectre team to jump to level.TeleportTarget, the Spectre player closest to a
// survivor. The mode script picks that player again every SURVIVAL_TELEPORT_UPDATE_PERIOD seconds ( UpdateTeleportTarget ).

function OnWeaponPrimaryAttack( attackParams )
{
	if ( !IsServer() )
		return 1

	// the mode script has level.TeleportTarget
	if ( GAMETYPE != SURVIVAL )
		return 1

	local player = self.GetWeaponOwner()
	if ( !IsAlive( player ) || !player.IsPlayer() || player.IsTitan() )
		return 1

	// in a drop pod, on a zipline or on a Titan
	if ( player.GetParent() != null )
		return 1

	local target = level.TeleportTarget
	if ( !IsAlive( target ) || target == player )
		return 1

	// Titanfall Online moved the player with Teleport_Native
	player.SetOrigin( target.GetOrigin() )
	player.SetAngles( target.GetAngles() )
	player.SetVelocity( Vector( 0, 0, 0 ) )

	return 1
}
