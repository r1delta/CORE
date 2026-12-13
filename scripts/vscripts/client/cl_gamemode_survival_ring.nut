// Survival: what the closing ring (mp/_survival_ring.nut) shows a player. The ring closes in rounds, and the server tells
// the round, whether the ring closes or stands still, when that changes and the round's circle (level.nv.survivalRing*).
//   - The countdown under the minimap, which is Defuse's stopwatch (cl_big_brother.nut): the time until the ring closes while
//     it stands still, flashing for its last SURVIVAL_RING_TIMER_FLASH_TIME seconds, and the time until it is done while it
//     closes. It is part of the cockpit's HUD (scripts/screens/survival_hud.res), so every cockpit has its own.
//   - The round's circle, which the ring closes to, on the minimap and the fullscreen map (client/cl_minimap_ring.nut).
//   - Apex Legends' look of the world outside the ring, while the view is outside it: its color correction
//     (materials/correction/outside_ring.raw_hdr there), resampled to this game's 32 x 32 x 32 table, which washes the
//     colors out, and an orange sheen over the whole screen (resource/ui/HudSurvivalRing.res) in place of its screen effect
//     (P_ring_FP_hit_01), a particle system this game does not have.

const SURVIVAL_RING_TIMER_FLASH_TIME = 10.0
const SURVIVAL_RING_OUTSIDE_CORRECTION = "materials/correction/survival_outside_ring.raw"
const SURVIVAL_RING_OUTSIDE_SHEEN_ALPHA = 36		// of 255, the sheen at its strongest
const SURVIVAL_RING_OUTSIDE_FADE_TIME = 0.5		// seconds the look takes to come and to go

// what the countdown's time looks like, SurvivalRing_UpdateTimer
enum eSurvivalRingTimerColor
{
	CLOSING
	STANDING
	FLASH_YELLOW
	FLASH_RED
}

function main()
{
	file.outsideSheen <- null
	// a color correction is on from the start
	file.outsideCorrection <- ColorCorrection_Register( SURVIVAL_RING_OUTSIDE_CORRECTION )
	ColorCorrection_SetWeight( file.outsideCorrection, 0.0 )

	RegisterServerVarChangeCallback( "survivalRingRoundX", SurvivalRing_RoundCircleChanged )
	RegisterServerVarChangeCallback( "survivalRingRoundY", SurvivalRing_RoundCircleChanged )
	RegisterServerVarChangeCallback( "survivalRingRoundRadius", SurvivalRing_RoundCircleChanged )

	AddCreatePilotCockpitCallback( SurvivalRing_CockpitCreated )
	AddCreateTitanCockpitCallback( SurvivalRing_CockpitCreated )
	AddCallback_OnClientScriptInit( SurvivalRing_Initialize )
}

function SurvivalRing_Initialize( player )
{
	file.outsideSheen = HudElement( "SurvivalRingOutsideSheen" )

	SurvivalRing_RoundCircleChanged()
	thread SurvivalRing_ViewThink()
}

// A cockpit's countdown: its elements, and what they show
function SurvivalRing_CockpitCreated( cockpit, player )
{
	local vgui = cockpit.GetMainVGUI()
	local panel = vgui.GetPanel()

	local group = HudElementGroup( "SurvivalRingTimer" )
	group.CreateElement( "SurvivalRingTimerBG", panel )
	group.CreateElement( "SurvivalRingTimerIcon", panel )

	local timer = { group = group, on = false, closing = false, changeTime = 0.0, color = null }
	timer.label <- group.CreateElement( "SurvivalRingTimerLabel", panel )
	timer.text <- group.CreateElement( "SurvivalRingTimerText", panel )
	vgui.s.survivalRingTimer <- timer
}

// The server told the round's circle, or it is first known
function SurvivalRing_RoundCircleChanged()
{
	local radius = level.nv.survivalRingRoundRadius
	MinimapRing_SetNextCircle( radius > 0 ? { x = level.nv.survivalRingRoundX, y = level.nv.survivalRingRoundY, radius = radius } : null )
}

// Every frame: the countdown of the cockpit the view is in, and the look of the world outside the ring, which comes and
// goes with the view
function SurvivalRing_ViewThink()
{
	local correction = file.outsideCorrection
	local sheen = file.outsideSheen
	local weight = 0.0
	local lastTime = Time()

	for ( ;; )
	{
		local player = GetLocalViewPlayer()
		local cockpit = IsValid( player ) ? player.GetCockpit() : null
		if ( IsValid( cockpit ) )
		{
			local vgui = cockpit.GetMainVGUI()
			if ( IsValid( vgui ) && "survivalRingTimer" in vgui.s )
				SurvivalRing_UpdateTimer( vgui.s.survivalRingTimer )
		}

		// the kill replay turns the time back
		local now = Time()
		local step = max( now - lastTime, 0.0 ) / SURVIVAL_RING_OUTSIDE_FADE_TIME
		lastTime = now

		local target = SurvivalRing_IsViewOutside( player ) ? 1.0 : 0.0
		if ( weight != target )
		{
			// the color correction takes the place of the level's own, as in Apex Legends
			if ( weight == 0.0 )
			{
				ColorCorrection_SetExclusive( correction, true )
				sheen.Show()
			}

			weight = target > weight ? min( weight + step, 1.0 ) : max( weight - step, 0.0 )
			ColorCorrection_SetWeight( correction, weight )
			sheen.SetAlpha( weight * SURVIVAL_RING_OUTSIDE_SHEEN_ALPHA )

			if ( weight == 0.0 )
			{
				ColorCorrection_SetExclusive( correction, false )
				sheen.Hide()
			}
		}

		WaitFrame()
	}
}

// A cockpit's countdown is up while a round is on, but not over the kill replay, which shows the past. Its time is white,
// flashes red and yellow before the ring closes, as Defuse's does before the bomb explodes, and has the ring's color while
// the ring closes.
function SurvivalRing_UpdateTimer( timer )
{
	if ( level.nv.survivalRingRound == 0 || IsWatchingKillReplay() )
	{
		if ( timer.on )
		{
			timer.on = false
			timer.text.DisableAutoText()
			timer.group.Hide()
		}
		return
	}

	local closing = level.nv.survivalRingClosing
	local changeTime = level.nv.survivalRingChangeTime
	if ( !timer.on || timer.closing != closing || timer.changeTime != changeTime )
	{
		timer.on = true
		timer.closing = closing
		timer.changeTime = changeTime
		timer.color = null

		timer.label.SetText( closing ? "#SURVIVAL_RING_CLOSING" : "#SURVIVAL_RING_CLOSES_IN" )
		timer.text.SetAutoText( "", HATT_COUNTDOWN_TIME, changeTime )
		if ( !timer.text.IsAutoText() )
			timer.text.EnableAutoText()
		timer.group.Show()
	}

	local color = eSurvivalRingTimerColor.CLOSING
	if ( !closing )
	{
		local timeLeft = changeTime - Time()
		if ( timeLeft > SURVIVAL_RING_TIMER_FLASH_TIME )
			color = eSurvivalRingTimerColor.STANDING
		else
			color = ( timeLeft * 2.0 ).tointeger() % 2 == 0 ? eSurvivalRingTimerColor.FLASH_YELLOW : eSurvivalRingTimerColor.FLASH_RED
	}
	if ( timer.color == color )
		return

	timer.color = color
	switch ( color )
	{
		case eSurvivalRingTimerColor.CLOSING:
			timer.text.SetColor( 255, 120, 40, 255 )
			break

		case eSurvivalRingTimerColor.STANDING:
			timer.text.SetColor( 255, 255, 255, 255 )
			break

		case eSurvivalRingTimerColor.FLASH_YELLOW:
			timer.text.ColorOverTime( 255, 255, 0, 255, 0.5 )
			break

		case eSurvivalRingTimerColor.FLASH_RED:
			timer.text.ColorOverTime( 255, 0, 0, 255, 0.5 )
			break
	}
}

// The player whose view this is is alive and outside the ring (the replicated r1d_border_* convars)
function SurvivalRing_IsViewOutside( player )
{
	if ( GetConVarInt( "r1d_border_enable" ) <= 0 || GetConVarInt( "r1d_border_shape" ) != 1 )
		return false

	if ( !IsValid( player ) || !IsAlive( player ) )
		return false

	local origin = player.GetOrigin()
	local dx = origin.x - GetConVarFloat( "r1d_border_center_x" )
	local dy = origin.y - GetConVarFloat( "r1d_border_center_y" )
	local radius = GetConVarFloat( "r1d_border_radius" )
	return dx * dx + dy * dy > radius * radius
}
