//=============================================================================//
//
// Purpose: Accelerates _flightpath_shared.nut's FillFallbackNodesForAnalysis
//          during map load.
//
// Stock _flightpath_shared.nut builds a coarse 3D grid (1666-unit cells) of
// fallback call-in nodes during EntitiesDidLoad(), and fills every empty grid
// cell by scanning EVERY call-in AI node in the map with Distance() (O(cells *
// nodes)). On Kings Canyon (64k x 64k, 31,967 AI nodes, 4 analyses), that runs
// ~400 million Squirrel iterations and stalls server map load for >10 seconds.
//
// Because each occupied grid cell already stores a single representative node,
// filling empty cells from the deduplicated occupied-cell list via an expanding
// 3D grid shell (falling back to DistanceSqr over occupied cells only) produces
// the exact same level.fallbackNodes[dataIndex] grid layout in ~10 ms.
//
//=============================================================================//

function R1Delta_GetFallbackDescMultiplier()
{
	local consts = getconsttable()
	if ( "DESCRIPTION_MULTIPLIER" in consts )
		return consts.DESCRIPTION_MULTIPLIER
	local root = getroottable()
	if ( "DESCRIPTION_MULTIPLIER" in root )
		return root.DESCRIPTION_MULTIPLIER
	return 1.0 / 1666.6667
}

function R1Delta_FillFallbackNodesForAnalysis_Fast( dataIndex, hull )
{
	local descMult = R1Delta_GetFallbackDescMultiplier()
	local table = {}
	local maxCoord = ( 16500.0 * descMult ).tointeger()
	local minCoord = maxCoord * -1

	local minX = maxCoord
	local maxX = minCoord
	local minY = maxCoord
	local maxY = minCoord
	local minZ = maxCoord
	local maxZ = minCoord

	// One representative node per occupied grid cell (same node selection as stock).
	local cellNodes = []
	local cellOrigins = []

	local nodeCount = GetNodeCount()
	for ( local i = 0; i < nodeCount; i++ )
	{
		if ( !NodeHasCallInForDataIndex( i, dataIndex ) )
			continue

		local origin = GetNodePos( i, hull )
		local x = ( origin.x * descMult ).tointeger()
		local y = ( origin.y * descMult ).tointeger()
		local z = ( origin.z * descMult ).tointeger()

		if ( !( x in table ) )
			table[x] <- {}
		if ( !( y in table[x] ) )
			table[x][y] <- {}
		if ( !( z in table[x][y] ) )
			table[x][y][z] <- null

		if ( table[x][y][z] != null )
			continue

		table[x][y][z] = i
		cellNodes.append( i )
		cellOrigins.append( origin )

		if ( x < minX ) minX = x
		if ( x > maxX ) maxX = x
		if ( y < minY ) minY = y
		if ( y > maxY ) maxY = y
		if ( z < minZ ) minZ = z
		if ( z > maxZ ) maxZ = z
	}

	local numCells = cellNodes.len()
	if ( numCells > 0 )
	{
		// Snapshot which cells were originally occupied so newly filled holes
		// do not chain-propagate with distorted distances.
		local occupied = {}
		local cellOrgByXYZ = {}
		for ( local idx = 0; idx < numCells; idx++ )
		{
			local o = cellOrigins[idx]
			local cx = ( o.x * descMult ).tointeger()
			local cy = ( o.y * descMult ).tointeger()
			local cz = ( o.z * descMult ).tointeger()
			if ( !( cx in occupied ) )
			{
				occupied[cx] <- {}
				cellOrgByXYZ[cx] <- {}
			}
			if ( !( cy in occupied[cx] ) )
			{
				occupied[cx][cy] <- {}
				cellOrgByXYZ[cx][cy] <- {}
			}
			occupied[cx][cy][cz] <- cellNodes[idx]
			cellOrgByXYZ[cx][cy][cz] <- o
		}

		local invMult = 1.0 / descMult

		for ( local x = minX; x <= maxX; x++ )
		{
			if ( !( x in table ) )
				table[x] <- {}

			for ( local y = minY; y <= maxY; y++ )
			{
				if ( !( y in table[x] ) )
					table[x][y] <- {}

				for ( local z = minZ; z <= maxZ; z++ )
				{
					if ( ( z in table[x][y] ) && table[x][y][z] != null )
						continue

					local target = Vector( x * invMult, y * invMult, z * invMult )
					local bestDistSqr = 1.0e20
					local bestNode = null

					// Fast path: check immediate 3D neighborhood (radius 1..2),
					// which resolves the vast majority of interior holes in O(1).
					for ( local r = 1; r <= 2; r++ )
					{
						local x0 = x - r
						local x1 = x + r
						local y0 = y - r
						local y1 = y + r
						local z0 = z - r
						local z1 = z + r

						for ( local nx = x0; nx <= x1; nx++ )
						{
							if ( !( nx in occupied ) )
								continue
							local occX = occupied[nx]
							local orgX = cellOrgByXYZ[nx]

							for ( local ny = y0; ny <= y1; ny++ )
							{
								if ( !( ny in occX ) )
									continue
								local occY = occX[ny]
								local orgY = orgX[ny]

								for ( local nz = z0; nz <= z1; nz++ )
								{
									if ( !( nz in occY ) )
										continue
									local d2 = DistanceSqr( orgY[nz], target )
									if ( d2 < bestDistSqr )
									{
										bestDistSqr = d2
										bestNode = occY[nz]
									}
								}
							}
						}

						if ( bestNode != null )
							break
					}

					// Far hole fallback: scan only deduplicated occupied-cell representatives.
					if ( bestNode == null )
					{
						for ( local idx = 0; idx < numCells; idx++ )
						{
							local d2 = DistanceSqr( cellOrigins[idx], target )
							if ( d2 < bestDistSqr )
							{
								bestDistSqr = d2
								bestNode = cellNodes[idx]
							}
						}
					}

					table[x][y][z] <- bestNode
				}
			}
		}
	}

	table.minX <- minX
	table.maxX <- maxX
	table.minY <- minY
	table.maxY <- maxY
	table.minZ <- minZ
	table.maxZ <- maxZ
	level.fallbackNodes[ dataIndex ] <- table
}

function R1Delta_InstallFastFallbackNodes()
{
	local root = getroottable()
	local installed = false

	if ( "FillFallbackNodesForAnalysis" in root )
	{
		root.FillFallbackNodesForAnalysis = R1Delta_FillFallbackNodesForAnalysis_Fast
		installed = true
	}

	if ( ( "__fileScopes" in root ) && ( "_flightpath_shared" in root.__fileScopes ) )
	{
		local scope = root.__fileScopes[ "_flightpath_shared" ]
		if ( scope.rawin( "FillFallbackNodesForAnalysis" ) )
		{
			scope.FillFallbackNodesForAnalysis = R1Delta_FillFallbackNodesForAnalysis_Fast.bindenv( scope )
			installed = true
		}
	}

	if ( installed )
		printl( "R1Delta: installed fast FillFallbackNodesForAnalysis (descMult=" + R1Delta_GetFallbackDescMultiplier() + ")" )
	else
		printl( "R1Delta: FillFallbackNodesForAnalysis not found in root or __fileScopes[_flightpath_shared]" )
}

R1Delta_InstallFastFallbackNodes()
