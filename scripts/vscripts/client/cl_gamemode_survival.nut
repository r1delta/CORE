// Survival, from Titanfall Online, client side: teams of survivors (TEAM_SURVIVAL0 and up, two or three players each) against the Spectre team
// (TEAM_SPECTRE), which a survivor joins after running out of lives. The loot on the ground is in cl_gamemode_survival_item.nut
// and the HUD in cl_gamemode_survival_hud.nut; what the closing ring shows is in cl_gamemode_survival_ring.nut. The scoreboard key
// opens the skill menu (see ScoreboardButtonPressed in cl_scoreboard.nut).

const SURVIVAL_INTRO_FADE_TIME = 1.0	// the intro screen's fade in from black, as the drop pod ride starts

function main()
{
	IncludeFile( "client/cl_gamemode_survival_item" )
	IncludeFile( "client/cl_gamemode_survival_hud" )
	IncludeFile( "client/cl_gamemode_survival_ring" )

	SetCallback_OnSpectatorChange( SpectatorChange )
	SetCallback_OnYouRespawn( YouRespwan )
	AddOnPlayerTeamChangedCallback( PlayerTeamChanged )

	// The Spectre team and the survivor teams get the Militia music. The tables are shared, so music a level registers for the
	// Militia later is theirs too.
	level.musicForTeam[ TEAM_SPECTRE ] <- level.musicForTeam[ TEAM_MILITIA ]
	for ( local team = TEAM_SURVIVAL0; team < TEAM_COUNT; team++ )
		level.musicForTeam[ team ] <- level.musicForTeam[ TEAM_MILITIA ]

	// A survivor team starts in its drop pod (mp/_gamemode_survival_droppod.nut), a cinematic intro: the intro screen only
	// fades in from black, with no text and no logo over the ride. The IMC's and the Militia's too: the intro screen takes
	// the team the player has when he connects, before he is put on his survivor team.
	if ( "introScreen" in level )
	{
		local teams = [ TEAM_IMC, TEAM_MILITIA ]
		for ( local team = TEAM_SURVIVAL0; team < TEAM_COUNT; team++ )
			teams.append( team )

		foreach ( team in teams )
		{
			level.introScreen[ team ] <- {
				text = [],
				textDisplayDuration = 0, textFadeInTime = 0, textFadeOutTime = 0, textFadeInSpacingTime = [ 0, 0, 0, 0, 0 ],
				teamLogoFadeInDelay = 0, teamLogoFadeInTime = 0, teamLogoDisplayDuration = 0, teamLogoFadeOutTime = 0,
				blackscreenDisplayDuration = 0, blackscreenFadeOutTime = SURVIVAL_INTRO_FADE_TIME
			}
		}
	}
}

function YouRespwan( player )
{
	UpdateSurvivalHud()
}

// Only Spectres can cycle through spectator targets. A dead survivor stays on the view the server gives.
function SpectatorChange( player )
{
	return player.GetTeam() == TEAM_SPECTRE
}

function PlayerTeamChanged( player )
{
	// the item icons are for survivors only, and a Spectre does not become a survivor again
	if ( !level.HideAllItemIcon && player == GetLocalClientPlayer() && player.GetTeam() == TEAM_SPECTRE )
	{
		DestroyAllItemIcon()
		level.HideAllItemIcon = true
	}

	UpdateSurvivalHud()
}
