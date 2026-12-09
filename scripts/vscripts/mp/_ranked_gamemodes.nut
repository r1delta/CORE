// Ranked Play values set by hand for each game mode. The server scripts that rated Ranked Play matches were never
// released. The death penalties are the ones the Ranked Play designer gave
// (https://www.reddit.com/r/titanfall/comments/2klo81/how_ranked_play_works_and_changes/); the rest are estimates to
// tune with the per-player lines mp/_ranked.nut prints at the end of each match ("[ranked]").
//
//   par                    contribution per minute that rates a performance of 100. Battlemark goals run from 4 (no
//                          battlemarks) to 136 (the last Diamond battlemark): par is the pace of a top player.
//   deathPenalty           contribution lost per pilot death (eRankedContributionType.LOSS_PILOT_DEATH)
//   pointsPerTitanDamage   contribution per point of damage dealt to enemy Titans (eRankedContributionType.DAMAGED_TITAN)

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
}

function GetRankedModeValues()
{
	return file.values[ GAMETYPE ]
}
