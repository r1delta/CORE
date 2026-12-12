// Ranked Play values set by hand for each game mode. The server scripts that rated Ranked Play matches were never
// released. The death penalties are the ones the Ranked Play designer gave
// (https://www.reddit.com/r/titanfall/comments/2klo81/how_ranked_play_works_and_changes/); the rest are estimates to
// tune with the per-player lines mp/_ranked.nut prints at the end of each match ("[ranked]").
//
//   par                    contribution per minute that rates a performance of 100. Battlemark goals run from 4 (no
//                          battlemarks) to 136 (the last Diamond battlemark): par is the pace of a top player.
//   deathPenalty           contribution lost per pilot death (eRankedContributionType.LOSS_PILOT_DEATH)
//   pointsPerTitanDamage   contribution per point of damage dealt to enemy Titans (eRankedContributionType.DAMAGED_TITAN)
//   pointsPerAssault       contribution per point of assault score (eRankedContributionType.ASSAULT); 1 without it
//   eventPoints            contribution type -> contribution per score event of that type, instead of the event's points
//   result                 what the win or loss (RankedWinLossPercent) goes by. "team" (without it): added for the
//                          winning team, taken from the losing one. "winner": added for the winning player alone.
//                          "placement": added for the winning player, half of it added for the rest of the top third of
//                          the players and taken from the bottom third. In the multi team modes the same by team.

function main()
{
	Globalize( GetRankedModeValues )

	file.values <- {}
	file.values[ ATTRITION ]			<- { par = 7.0,   deathPenalty = 3 }	// attrition points: pilot 4, Titan 5, grunt and Spectre 1
	file.values[ CAPTURE_POINT ]		<- { par = 350.0, deathPenalty = 90 }	// assault and defense score, pilot kills and assists
	file.values[ CAPTURE_THE_FLAG ]		<- { par = 170.0, deathPenalty = 60 }	// flag events, pilot kills and assists
	file.values[ TEAM_DEATHMATCH ]		<- { par = 120.0, deathPenalty = 60 }	// pilot kills 100, assists 50
	file.values[ PILOT_SKIRMISH ]		<- { par = 120.0, deathPenalty = 60 }
	file.values[ MARKED_FOR_DEATH ]		<- { par = 160.0, deathPenalty = 60 }	// marked events, pilot kills and assists
	file.values[ MARKED_FOR_DEATH_PRO ]	<- { par = 160.0, deathPenalty = 60 }
	file.values[ LAST_TITAN_STANDING ]	<- { par = 130.0, deathPenalty = 0, pointsPerTitanDamage = 0.04 }	// a Titan's worth of damage is about 400
	file.values[ SCAVENGER ]			<- { par = 200.0, deathPenalty = 60 }	// ore deposited (GetRankedModeValues), pilot kills 100, assists 50
	file.values[ TITAN_BRAWL ]			<- { par = 300.0, deathPenalty = 50, pointsPerTitanDamage = 0.01 }	// a kill is 100 and a Titan's worth of damage about 100
	file.values[ FFA ]					<- { par = 190.0, deathPenalty = 40, result = "placement", eventPoints = {} }	// pilot kills 100, assists 25
	file.values[ FFA ].eventPoints[ eRankedContributionType.TDM_PILOT_ASSISTS ] <- 25
	file.values[ GUN_GAME ]				<- { par = 200.0, deathPenalty = 25, pointsPerAssault = 100, result = "winner" }	// weapon levels
	file.values[ FIRETEAM ]				<- { par = 7.0,   deathPenalty = 3, result = "placement" }	// attrition points, as Attrition
	file.values[ WINGMAN_FFA ]			<- { par = 200.0, deathPenalty = 40, result = "placement" }	// pilot kills 100, assists 50
	// One life a round. A round of a top player: about a minute and a half of play with one or two pilot kills, a bomb
	// planted (150) every few rounds and a bomb defused (400) now and then
	file.values[ BIG_BROTHER ]			<- { par = 140.0, deathPenalty = 60 }	// bombs planted and defused, pilot kills 100, assists 50
}

function GetRankedModeValues()
{
	local values = file.values[ GAMETYPE ]

	// Ore deposited is worth its share of the score limit as much as a Pilot kill is in Pilot Hunter: 100 for 1 of 50
	if ( GAMETYPE == SCAVENGER && !( "pointsPerAssault" in values ) )
		values.pointsPerAssault <- 100.0 * 50 / GetScoreLimit_FromPlaylist()

	return values
}
