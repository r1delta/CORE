// The world border's ring (the replicated r1d_border_* convars with shape 1: Survival's closing ring, mp/_survival_ring.nut)
// on the minimap and on the fullscreen map, in the ring's color.
//
// Both maps are the game's own control (CMapOverview), which tells the scripts nothing, so what they show is worked out here:
//   - The minimap has the player at its center and the view's direction up. From its center to its top edge it shows the
//     display distance of the level's overview (displayDist in resource/overviews/<map>.txt) times the minimap zoom.
//   - The fullscreen map shows the window of SetFullscreenMinimapParameters (client/cl_fullscreen_map.nut): that point at
//     its center, that yaw up, the display distance times that zoom to its edge.
// The scripts can not read the overview: a level says its display distance in client/levels/cl_<map>.nut
// (SetMinimapDisplayDist). Without it no ring is drawn.
//
// The ring is a chain of straight pieces of line along the part of it the map shows: ImagePanels pinned by their centers to
// the map's center (scripts/screens/minimap_ring_hud.res, resource/ui/HudMinimapRing.res), moved, sized and turned every
// frame. Nothing clips a HUD image to the map's panel, so a picture of the whole ring would not do.
//
// A second chain of pieces, white, draws the circle the ring closes to next when a mode has one
// (MinimapRing_SetNextCircle: the round's circle of Survival's ring, client/cl_gamemode_survival_ring.nut).

const MINIMAP_RING_LINES = 24				// pieces of each chain in minimap_ring_hud.res
const MINIMAP_RING_FULLSCREEN_LINES = 48		// pieces of each chain in HudMinimapRing.res
const MINIMAP_RING_THICKNESS = 0.045			// a piece's height by the minimap's (the line is the middle half of the picture)
const MINIMAP_RING_FULLSCREEN_THICKNESS = 0.014
const MINIMAP_RING_FLATNESS = 0.2			// a piece's middle is no farther off the ring, in the map's pixels
// The minimap's frame (MinimapFG) is narrower than its panel: how far inside the panel's edges the ring ends, by half the
// panel's width (left, right) and height (top, bottom)
const MINIMAP_RING_INSET_LEFT = 0.10
const MINIMAP_RING_INSET_RIGHT = 0.03
const MINIMAP_RING_INSET_TOP = 0.10
const MINIMAP_RING_INSET_BOTTOM = 0.03

function main()
{
	Globalize( SetMinimapDisplayDist )
	Globalize( MinimapRing_InitCockpit )
	Globalize( MinimapRing_InitFullscreen )
	Globalize( MinimapRing_ShowFullscreen )
	Globalize( MinimapRing_SetNextCircle )

	RegisterSignal( "MinimapRing_ShowFullscreen" )

	level.minimapDisplayDist <- null

	file.fullscreenLines <- []
	file.fullscreenNextLines <- []
	file.ring <- { x = 0.0, y = 0.0, radius = 0.0 }	// the ring, MinimapRing_GetRing
	file.nextCircle <- null							// { x, y, radius } of the circle the ring closes to next
	file.color <- { text = "", r = 255, g = 255, b = 255 }
	// the angles the ring crosses the panel's edges at, and the parts of the ring inside the panel (from, to, from, to ...)
	file.cuts <- []
	file.arcs <- []
}

function SetMinimapDisplayDist( displayDist )
{
	level.minimapDisplayDist = displayDist.tofloat()
}

function MinimapRing_IsOn()
{
	return level.minimapDisplayDist != null && GetConVarInt( "r1d_border_enable" ) > 0 && GetConVarInt( "r1d_border_shape" ) == 1
}

// circle: { x, y, radius } of the circle the ring closes to next, null for none
function MinimapRing_SetNextCircle( circle )
{
	file.nextCircle = circle
}

// The ring as it is now (the replicated convars), as a circle
function MinimapRing_GetRing()
{
	local ring = file.ring
	ring.x = GetConVarFloat( "r1d_border_center_x" )
	ring.y = GetConVarFloat( "r1d_border_center_y" )
	ring.radius = GetConVarFloat( "r1d_border_radius" )
	return ring
}

// A cockpit's minimap (MainHud_InitMinimap)
function MinimapRing_InitCockpit( cockpit, vgui )
{
	local panel = vgui.GetPanel()
	local lines = []
	local nextLines = []
	for ( local i = 0; i < MINIMAP_RING_LINES; i++ )
	{
		lines.append( panel.HudElement( "MinimapRingLine" + i ) )
		nextLines.append( panel.HudElement( "MinimapRingNextLine" + i ) )
	}

	thread MinimapRing_CockpitThink( cockpit, vgui.s.minimapGroup.elements[ "Minimap" ], lines, nextLines )
}

function MinimapRing_CockpitThink( cockpit, minimap, lines, nextLines )
{
	cockpit.EndSignal( "OnDestroy" )

	local halfWidth = minimap.GetWidth() * 0.5
	local halfHeight = minimap.GetHeight() * 0.5
	local thickness = halfHeight * 2.0 * MINIMAP_RING_THICKNESS
	local minX = -halfWidth * ( 1.0 - MINIMAP_RING_INSET_LEFT )
	local maxX = halfWidth * ( 1.0 - MINIMAP_RING_INSET_RIGHT )
	local minY = -halfHeight * ( 1.0 - MINIMAP_RING_INSET_TOP )
	local maxY = halfHeight * ( 1.0 - MINIMAP_RING_INSET_BOTTOM )
	local colorText = ""
	local ring = { lines = lines, shown = 0 }
	local next = { lines = nextLines, shown = 0 }

	for ( ;; )
	{
		local player = GetLocalViewPlayer()
		if ( MinimapRing_IsOn() && minimap.IsVisible() && IsValid( player ) )
		{
			colorText = MinimapRing_UpdateColor( lines, colorText )

			local zoom = GetCustomMinimapZoom()
			local scale = halfHeight / ( zoom == null ? level.minimapDisplayDist : level.minimapDisplayDist * zoom )
			local origin = player.GetOrigin()
			local yaw = player.EyeAngles().y
			MinimapRing_DrawChain( ring, MinimapRing_GetRing(), origin, yaw, scale, minX, maxX, minY, maxY, thickness )
			MinimapRing_DrawChain( next, file.nextCircle, origin, yaw, scale, minX, maxX, minY, maxY, thickness )
		}
		else
		{
			MinimapRing_HideChain( ring )
			MinimapRing_HideChain( next )
		}

		WaitFrame()
	}
}

// InitFullscreenMap
function MinimapRing_InitFullscreen()
{
	for ( local i = 0; i < MINIMAP_RING_FULLSCREEN_LINES; i++ )
	{
		file.fullscreenLines.append( HudElement( "MinimapRingLineFullscreen" + i ) )
		file.fullscreenNextLines.append( HudElement( "MinimapRingNextLineFullscreen" + i ) )
	}
}

// ShowFullMap: the fullscreen map is up, with origin at its center and yaw up; it stays while level.showingFullscreenMap
function MinimapRing_ShowFullscreen( origin, yaw, zoom )
{
	level.ent.Signal( "MinimapRing_ShowFullscreen" )
	level.ent.EndSignal( "MinimapRing_ShowFullscreen" )

	local lines = file.fullscreenLines
	local nextLines = file.fullscreenNextLines
	OnThreadEnd(
		function() : ( lines, nextLines )
		{
			foreach ( line in lines )
				line.Hide()
			foreach ( line in nextLines )
				line.Hide()
		}
	)

	local map = HudElement( "MinimapFullscreen_Square" )
	local halfWidth = map.GetWidth() * 0.5
	local halfHeight = map.GetHeight() * 0.5
	local thickness = halfHeight * 2.0 * MINIMAP_RING_FULLSCREEN_THICKNESS
	local colorText = ""
	local ring = { lines = lines, shown = 0 }
	local next = { lines = nextLines, shown = 0 }

	while ( level.showingFullscreenMap )
	{
		if ( MinimapRing_IsOn() )
		{
			colorText = MinimapRing_UpdateColor( lines, colorText )

			local scale = halfHeight / ( level.minimapDisplayDist * zoom )
			MinimapRing_DrawChain( ring, MinimapRing_GetRing(), origin, yaw, scale, -halfWidth, halfWidth, -halfHeight, halfHeight, thickness )
			MinimapRing_DrawChain( next, file.nextCircle, origin, yaw, scale, -halfWidth, halfWidth, -halfHeight, halfHeight, thickness )
		}
		else
		{
			MinimapRing_HideChain( ring )
			MinimapRing_HideChain( next )
		}

		WaitFrame()
	}
}

// Draws a circle ({ x, y, radius }, null for none) with a chain of pieces ({ lines, shown }: shown of the lines are visible,
// the first ones) and hides the pieces it does not take
function MinimapRing_DrawChain( chain, circle, origin, yaw, scale, minX, maxX, minY, maxY, thickness )
{
	local lines = chain.lines
	local used = circle == null ? 0 : MinimapRing_Draw( lines, chain.shown, circle, origin, yaw, scale, minX, maxX, minY, maxY, thickness )
	for ( local i = used; i < chain.shown; i++ )
		lines[i].Hide()
	chain.shown = used
}

function MinimapRing_HideChain( chain )
{
	for ( local i = 0; i < chain.shown; i++ )
		chain.lines[i].Hide()
	chain.shown = 0
}

// The pieces take the ring's color (r1d_border_color, "r g b") when it is not the one they have (colorText). Returns it.
function MinimapRing_UpdateColor( lines, colorText )
{
	local text = GetConVarString( "r1d_border_color" )
	if ( text == colorText )
		return colorText

	local color = file.color
	if ( text != color.text )
	{
		local parts = split( text, " " )
		if ( parts.len() >= 3 )
		{
			color.r = parts[0].tointeger()
			color.g = parts[1].tointeger()
			color.b = parts[2].tointeger()
		}
		color.text = text
	}

	foreach ( line in lines )
		line.SetColor( color.r, color.g, color.b, 255 )
	return text
}

// Lays pieces along the part of a circle ({ x, y, radius } in the world) inside a rectangle of a map's panel (minX to maxX,
// minY to maxY from the panel's center, x right and y down). The map has the world position origin at its center and yaw
// up, at scale pixels a world unit. shown: the pieces that are visible now, the first of lines. Returns the pieces used.
function MinimapRing_Draw( lines, shown, circle, origin, yaw, scale, minX, maxX, minY, maxY, thickness )
{
	local radius = circle.radius * scale
	if ( radius <= 0.0 )
		return 0

	// the circle's center from the panel's, x right and y down
	local dx = circle.x - origin.x
	local dy = circle.y - origin.y
	local yawRad = yaw * PI / 180.0
	local yawSin = sin( yawRad )
	local yawCos = cos( yawRad )
	local centerX = ( dx * yawSin - dy * yawCos ) * scale
	local centerY = -( dx * yawCos + dy * yawSin ) * scale

	// The parts of the ring inside the rectangle, as angles from its center (0 right, PI / 2 down)
	local arcs = file.arcs
	arcs.clear()
	if ( centerX - radius >= minX && centerX + radius <= maxX && centerY - radius >= minY && centerY + radius <= maxY )
	{
		arcs.append( 0.0 )
		arcs.append( 2.0 * PI )
	}
	else
	{
		local cuts = file.cuts
		cuts.clear()
		MinimapRing_AddSideCuts( cuts, ( minX - centerX ) / radius )
		MinimapRing_AddSideCuts( cuts, ( maxX - centerX ) / radius )
		MinimapRing_AddTopCuts( cuts, ( minY - centerY ) / radius )
		MinimapRing_AddTopCuts( cuts, ( maxY - centerY ) / radius )
		cuts.sort()

		// between two cuts the ring is all inside or all outside
		local count = cuts.len()
		for ( local i = 0; i < count; i++ )
		{
			local from = cuts[i]
			local to = i + 1 < count ? cuts[i + 1] : cuts[0] + 2.0 * PI
			local middle = ( from + to ) * 0.5
			local x = centerX + radius * cos( middle )
			local y = centerY + radius * sin( middle )
			if ( x < minX || x > maxX || y < minY || y > maxY )
				continue

			arcs.append( from )
			arcs.append( to )
		}
	}

	local arcCount = arcs.len() / 2
	if ( arcCount == 0 )
		return 0

	local total = 0.0
	for ( local i = 0; i < arcCount; i++ )
		total += arcs[i * 2 + 1] - arcs[i * 2]

	// A piece each, the rest of them by the parts' lengths; no more than it takes to stay MINIMAP_RING_FLATNESS near the ring
	local spare = lines.len() - arcCount
	local maxStep = 2.0 * acos( max( -1.0, 1.0 - MINIMAP_RING_FLATNESS / radius ) )
	local used = 0
	for ( local i = 0; i < arcCount && used < lines.len(); i++ )
	{
		local from = arcs[i * 2]
		local span = arcs[i * 2 + 1] - from
		local pieces = min( 1 + ( spare * span / total ).tointeger(), ceil( span / maxStep ).tointeger() )
		if ( pieces < 1 )
			pieces = 1
		if ( pieces > lines.len() - used )
			pieces = lines.len() - used

		// a piece is the chord of its step: a pixel longer, so the pieces join
		local step = span / pieces
		local length = ( 2.0 * radius * sin( step * 0.5 ) + 1.5 ).tointeger()
		local middleDist = radius * cos( step * 0.5 )
		for ( local j = 0; j < pieces; j++ )
		{
			local middle = from + step * ( j + 0.5 )
			local line = lines[used]
			line.SetSize( length, thickness )
			line.SetPos( floor( centerX + middleDist * cos( middle ) + 0.5 ), floor( centerY + middleDist * sin( middle ) + 0.5 ) )
			line.SetRotation( -90.0 - middle * 180.0 / PI )
			if ( used >= shown )
				line.Show()
			used++
		}
	}

	return used
}

// The angles the ring crosses a side edge of the rectangle at: cosine is the edge's distance from the ring's center by its radius
function MinimapRing_AddSideCuts( cuts, cosine )
{
	if ( fabs( cosine ) >= 1.0 )
		return

	local angle = acos( cosine )
	cuts.append( angle )
	cuts.append( 2.0 * PI - angle )
}

// The same for the top or the bottom edge
function MinimapRing_AddTopCuts( cuts, sine )
{
	if ( fabs( sine ) >= 1.0 )
		return

	local angle = asin( sine )
	cuts.append( angle < 0.0 ? angle + 2.0 * PI : angle )
	cuts.append( PI - angle )
}
