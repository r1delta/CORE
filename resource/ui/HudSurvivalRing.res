// Survival's closing ring (client/cl_gamemode_survival_ring.nut): the orange sheen over the whole view while it is outside
// the ring. The ring's countdown is the cockpit's (scripts/screens/survival_hud.res).
Resource/UI/HudSurvivalRing.res
{
	SurvivalRingOutsideSheen
	{
		ControlName				ImagePanel
		wide					%100
		tall					%100
		visible					0
		image					HUD/white
		scaleImage				1
		drawColor				"255 110 30 255"

		zpos					-1000
	}
}
