//=============================================================================//
//
// Purpose: Server-side enforcement and Friday Night Fights zone / shrinking
//          ring controller for the mp_wargames-style diegetic world border.
//
// Reads the replicated r1d_border_* convars (src/game/shared/worldborder.cpp):
//  - Keeps players, Titans, and driveable vehicles (HL2 buggies) inside safe
//    bounds (default [-31800, +31800] on Kings Canyon, safely inside the
//    engine's +-32,760 prop collision & clipped Swamps edge).
//  - Applies smooth inward pushback on contact so buggies and wallrunning
//    pilots glance cleanly back into the playable zone instead of snagging.
//  - Drives Titanfall 1's native OutOfBoundsOverlayHUD countdown via
//    player.SetOutOfBoundsDeadTime() if a player is outside (e.g. caught by
//    a shrinking FNF ring).
//  - Hard-clamps inside +-32,400 on Kings Canyon so no nuke eject, grapple,
//    or high-speed vehicle launch can reach +-32,760.
//
//=============================================================================//

const WB_TICK_INTERVAL = 0.05
const WB_KC_MAP_NAME = "mp_rr_canyonlands_64k_x_64k"
const WB_KC_HARD_LIMIT = 32400.0
const WB_PUSH_MIN_SPEED = 260.0
const WB_PUSH_EXTRA_SPEED = 1.15
const WB_VEHICLE_PUSH_MARGIN = 64.0
const WB_WARN_COOLDOWN = 2.0

WorldBorder <- {}
WorldBorder.oobPlayers <- {}
WorldBorder.warnTime <- {}
WorldBorder.shrinkGen <- 0
WorldBorder.lastShrinkSeq <- 0

function WorldBorder_IsActive()
{
	local enable = GetConVarInt( "r1d_border_enable" )
	if ( enable == 0 )
		return false
	if ( enable > 0 )
		return true

	// Auto-enable (-1) on Kings Canyon to fence away the clipped Swamps edge
	// and the +-32,760 static prop boundary.
	return GetMapName().tolower() == WB_KC_MAP_NAME
}

// Returns { dist, nx, ny, clampX, clampY } where dist < 0 inside, > 0 outside,
// and (nx, ny) is the unit vector pointing INWARD toward the playable zone.
function WorldBorder_Eval2D( x, y )
{
	local shape = GetConVarInt( "r1d_border_shape" )
	if ( shape == 1 )
	{
		local cx = GetConVarFloat( "r1d_border_center_x" )
		local cy = GetConVarFloat( "r1d_border_center_y" )
		local radius = GetConVarFloat( "r1d_border_radius" )
		if ( radius < 128.0 )
			radius = 128.0

		local dx = x - cx
		local dy = y - cy
		local len = sqrt( dx * dx + dy * dy )
		local dist = len - radius
		local nx = 0.0
		local ny = 0.0
		local clampX = x
		local clampY = y
		if ( len > 0.001 )
		{
			nx = -dx / len
			ny = -dy / len
			if ( dist > 0.0 )
			{
				clampX = cx + ( dx / len ) * ( radius - 8.0 )
				clampY = cy + ( dy / len ) * ( radius - 8.0 )
			}
		}
		return { dist = dist, nx = nx, ny = ny, clampX = clampX, clampY = clampY }
	}

	local minX = GetConVarFloat( "r1d_border_min_x" )
	local maxX = GetConVarFloat( "r1d_border_max_x" )
	local minY = GetConVarFloat( "r1d_border_min_y" )
	local maxY = GetConVarFloat( "r1d_border_max_y" )

	local dxMin = minX - x
	local dxMax = x - maxX
	local dyMin = minY - y
	local dyMax = y - maxY

	local clampX = x
	local clampY = y
	if ( clampX < minX ) clampX = minX + 8.0
	else if ( clampX > maxX ) clampX = maxX - 8.0
	if ( clampY < minY ) clampY = minY + 8.0
	else if ( clampY > maxY ) clampY = maxY - 8.0

	if ( dxMin > 0.0 || dxMax > 0.0 || dyMin > 0.0 || dyMax > 0.0 )
	{
		local ox = 0.0
		local oy = 0.0
		if ( dxMin > 0.0 ) ox = -dxMin
		else if ( dxMax > 0.0 ) ox = dxMax
		if ( dyMin > 0.0 ) oy = -dyMin
		else if ( dyMax > 0.0 ) oy = dyMax

		local dist = sqrt( ox * ox + oy * oy )
		local nx = ( dist > 0.001 ) ? ( -ox / dist ) : 0.0
		local ny = ( dist > 0.001 ) ? ( -oy / dist ) : 0.0
		return { dist = dist, nx = nx, ny = ny, clampX = clampX, clampY = clampY }
	}

	// Inside box: signed distance is negative distance to nearest wall.
	local dLeft = x - minX
	local dRight = maxX - x
	local dBottom = y - minY
	local dTop = maxY - y
	local best = dLeft
	local nx = 1.0
	local ny = 0.0
	if ( dRight < best ) { best = dRight; nx = -1.0; ny = 0.0 }
	if ( dBottom < best ) { best = dBottom; nx = 0.0; ny = 1.0 }
	if ( dTop < best ) { best = dTop; nx = 0.0; ny = -1.0 }
	return { dist = -best, nx = nx, ny = ny, clampX = clampX, clampY = clampY }
}

function WorldBorder_ClampHardKingsCanyon( ent )
{
	if ( GetMapName().tolower() != WB_KC_MAP_NAME )
		return

	local org = ent.GetOrigin()
	local cx = org.x
	local cy = org.y
	local clamped = false

	if ( cx < -WB_KC_HARD_LIMIT ) { cx = -WB_KC_HARD_LIMIT; clamped = true }
	else if ( cx > WB_KC_HARD_LIMIT ) { cx = WB_KC_HARD_LIMIT; clamped = true }

	if ( cy < -WB_KC_HARD_LIMIT ) { cy = -WB_KC_HARD_LIMIT; clamped = true }
	else if ( cy > WB_KC_HARD_LIMIT ) { cy = WB_KC_HARD_LIMIT; clamped = true }

	if ( clamped )
	{
		ent.SetOrigin( Vector( cx, cy, org.z ) )
		local vel = ent.GetVelocity()
		if ( ( org.x < -WB_KC_HARD_LIMIT && vel.x < 0 ) || ( org.x > WB_KC_HARD_LIMIT && vel.x > 0 ) )
			vel.x = -vel.x * 0.35
		if ( ( org.y < -WB_KC_HARD_LIMIT && vel.y < 0 ) || ( org.y > WB_KC_HARD_LIMIT && vel.y > 0 ) )
			vel.y = -vel.y * 0.35
		ent.SetVelocity( vel )
	}
}

function WorldBorder_ClearPlayerOOB( player )
{
	if ( player in WorldBorder.oobPlayers )
	{
		delete WorldBorder.oobPlayers[ player ]
		if ( IsValid( player ) )
			player.SetOutOfBoundsDeadTime( 0 )
	}
}

function WorldBorder_EnforcePlayer( player, pushback, oobTime )
{
	if ( !IsValid( player ) || !IsAlive( player ) )
	{
		WorldBorder_ClearPlayerOOB( player )
		return
	}

	// Hard safety clamp against +-32,760 always runs on Kings Canyon.
	WorldBorder_ClampHardKingsCanyon( player )

	local org = player.GetOrigin()
	local res = WorldBorder_Eval2D( org.x, org.y )

	if ( res.dist <= 0.0 )
	{
		WorldBorder_ClearPlayerOOB( player )
		return
	}

	// Player is outside the configured diegetic border.
	if ( pushback != 0 && !player.IsInAVehicle() )
	{
		local vel = player.GetVelocity()
		local outward = -( vel.x * res.nx + vel.y * res.ny )
		local pushSpeed = WB_PUSH_MIN_SPEED
		if ( outward > 0.0 )
			pushSpeed = max( pushSpeed, outward * WB_PUSH_EXTRA_SPEED )

		// Soft deflection near the wall; pull back inside if pushed past 128u in box mode.
		if ( GetConVarInt( "r1d_border_shape" ) == 0 && res.dist > 32.0 )
		{
			player.SetOrigin( Vector( res.clampX, res.clampY, org.z ) )
		}
		vel.x = vel.x + res.nx * pushSpeed
		vel.y = vel.y + res.ny * pushSpeed
		player.SetVelocity( vel )
	}

	// Drive Titanfall 1's native OutOfBoundsOverlayHUD countdown if still outside
	// (especially useful during shrinking FNF arena rings!). Skip kill while noclipping.
	if ( oobTime > 0.0 && !player.IsNoclipping() )
	{
		if ( !( player in WorldBorder.oobPlayers ) )
		{
			local deadTime = Time() + oobTime
			WorldBorder.oobPlayers[ player ] <- deadTime
			player.SetOutOfBoundsDeadTime( deadTime )
		}
		else if ( Time() >= WorldBorder.oobPlayers[ player ] )
		{
			// Out-of-bounds countdown expired.
			WorldBorder_ClearPlayerOOB( player )
			local consts = getconsttable()
			local dmgSrc = ( "eDamageSourceId" in consts ) ? consts.eDamageSourceId.outOfBounds : 0
			local dmgFlags = ( "DF_INSTANT" in consts ) ? consts.DF_INSTANT : 0
			player.Die( GetEntByIndex( 0 ), GetEntByIndex( 0 ), { scriptType = dmgFlags, damageSourceId = dmgSrc } )
		}
	}
	else if ( player.IsNoclipping() )
	{
		WorldBorder_ClearPlayerOOB( player )
	}
}

function WorldBorder_EnforceVehicles( pushback )
{
	local vehicles = GetEntArrayByClass_Expensive( "prop_vehicle_driveable" )
	foreach ( veh in vehicles )
	{
		if ( !IsValid( veh ) )
			continue

		WorldBorder_ClampHardKingsCanyon( veh )

		if ( pushback == 0 )
			continue

		local org = veh.GetOrigin()
		local res = WorldBorder_Eval2D( org.x, org.y )
		if ( res.dist + WB_VEHICLE_PUSH_MARGIN <= 0.0 )
			continue

		// Bounce/slide driveable vehicles cleanly back inside the border.
		if ( res.dist > 16.0 )
		{
			local safeX = res.clampX + res.nx * 32.0
			local safeY = res.clampY + res.ny * 32.0
			veh.SetOrigin( Vector( safeX, safeY, org.z + 4.0 ) )
		}

		local vel = veh.GetVelocity()
		local outward = -( vel.x * res.nx + vel.y * res.ny )
		if ( outward > -120.0 )
		{
			local kick = max( 220.0, outward * 1.25 )
			vel.x = vel.x + res.nx * kick
			vel.y = vel.y + res.ny * kick
			veh.SetVelocity( vel )
		}
	}
}

function WorldBorder_PollShrinkConVars()
{
	local seq = GetConVarInt( "r1d_border_shrink_seq" )
	if ( seq == WorldBorder.lastShrinkSeq )
		return

	WorldBorder.lastShrinkSeq = seq
	local target = GetConVarFloat( "r1d_border_shrink_target" )
	if ( target <= 0.0 )
	{
		FNF_StopRingShrink()
		return
	}

	local duration = GetConVarFloat( "r1d_border_shrink_duration" )
	local delay = GetConVarFloat( "r1d_border_shrink_delay" )
	FNF_StartRingShrink( target, duration, delay )
}

function WorldBorder_Think()
{
	// Let _mapspawn and _init finish setting up entities and convars.
	wait 0.5
	WorldBorder.lastShrinkSeq = GetConVarInt( "r1d_border_shrink_seq" )

	for ( ;; )
	{
		WorldBorder_PollShrinkConVars()

		if ( !WorldBorder_IsActive() )
		{
			foreach ( player, _ in clone WorldBorder.oobPlayers )
				WorldBorder_ClearPlayerOOB( player )
			wait 0.5
			continue
		}

		local pushback = GetConVarInt( "r1d_border_pushback" )
		local oobTime = GetConVarFloat( "r1d_border_oob_time" )

		foreach ( player in GetPlayerArray() )
			WorldBorder_EnforcePlayer( player, pushback, oobTime )

		WorldBorder_EnforceVehicles( pushback )

		// Prune disconnected players from OOB map.
		foreach ( player, _ in clone WorldBorder.oobPlayers )
		{
			if ( !IsValid( player ) )
				delete WorldBorder.oobPlayers[ player ]
		}

		wait WB_TICK_INTERVAL
	}
}

//-----------------------------------------------------------------------------
// Friday Night Fights live ring shrink helper (invoked by fnf_ring_shrink or
// server script). Smoothly updates replicated r1d_border_radius so every
// client's holographic cylinder wall contracts smoothly in real time.
//-----------------------------------------------------------------------------
function FNF_StartRingShrink( targetRadius, durationSeconds, delaySeconds = 0.0 )
{
	WorldBorder.shrinkGen++
	local gen = WorldBorder.shrinkGen
	thread FNF_RingShrinkThread( gen, targetRadius.tofloat(), durationSeconds.tofloat(), delaySeconds.tofloat() )
}

function FNF_StopRingShrink()
{
	WorldBorder.shrinkGen++
}

function FNF_RingShrinkThread( gen, targetRadius, durationSeconds, delaySeconds )
{
	if ( delaySeconds > 0.0 )
		wait delaySeconds

	if ( gen != WorldBorder.shrinkGen )
		return

	local startRadius = GetConVarFloat( "r1d_border_radius" )
	if ( durationSeconds <= 0.05 )
	{
		ServerCommand( "r1d_border_radius " + targetRadius )
		return
	}

	local startTime = Time()
	for ( ;; )
	{
		if ( gen != WorldBorder.shrinkGen )
			return

		local frac = ( Time() - startTime ) / durationSeconds
		if ( frac >= 1.0 )
		{
			ServerCommand( "r1d_border_radius " + targetRadius )
			return
		}

		local cur = startRadius + ( targetRadius - startRadius ) * frac
		ServerCommand( "r1d_border_radius " + format( "%.1f", cur ) )
		wait 0.1
	}
}

function WorldBorder_Main()
{
	thread WorldBorder_Think()
}

WorldBorder_Main()
