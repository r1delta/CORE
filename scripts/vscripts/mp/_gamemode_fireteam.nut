// Fireteam: Attrition between four teams of three Pilots (TEAM_SURVIVAL0 to TEAM_SURVIVAL3) and one neutral AI force
// (TEAM_SPECTRE) that is hostile to all of them. Kills score as in Attrition (mp/attrition.nut) for the killer's team: a Pilot
// 4, a Titan 5, a grunt or a Spectre 1. The first team to the score limit, or the team ahead at the time limit, wins.
// Teams, start positions, team scores and the winner are in mp/_multi_team, which Wingman FFA shares.

const FIRETEAM_AI_SQUAD_COUNT = 6	// twice the three squads of an Attrition side, so that a squad is four AI of one kind as there

function main()
{
	IncludeFile( "mp/_multi_team" )

	AddCallback_PlayerOrNPCKilled( Fireteam_OnPlayerOrNPCKilled )
	AddCallback_OnTitanDoomed( Fireteam_OnTitanDoomed )

	// no AI for the IMC and the Militia: the squads of the frontline system spawn for TEAM_SPECTRE only
	Disable_IMC()
	Disable_MILITIA()
	FlagClear( "Disable_SPECTRE" )
}

function EntitiesDidLoad()
{
	SetupAssaultPointKeyValues()

	// no turrets, as in Attrition
	local turrets = GetNPCArrayByClass( "npc_turret_sentry" )
	foreach ( turret in turrets )
	{
		turret.DisableTurret()
	}

	Fireteam_SetupNeutralAI()

	// monitor population and respawns
	thread SetupTeamDeathmatchNPCs()
}

// The neutral force is as many AI as Attrition has on both sides together on this map (24 or 18), in six squads. The squad
// system decides grunt or Spectre for each new squad ( ShouldSpawnSpectre in mp/_ai_soldiers, which keeps the share Attrition
// has for the number of Titans in the match ) and brings every squad in by drop pod ( SpawnFrontlineSquad ).
// Level scripts set the AI count of their map in their main(), so this runs after all of them.
function Fireteam_SetupNeutralAI()
{
	local aiCount = min( level.levelAICount[ TEAM_IMC ], level.gameModeAICount[ TEAM_IMC ] )
	aiCount += min( level.levelAICount[ TEAM_MILITIA ], level.gameModeAICount[ TEAM_MILITIA ] )

	// SetGameModeAICount() and SetLevelAICount() take no more than this
	if ( level.max_npc_per_side < aiCount )
		level.max_npc_per_side = aiCount

	SetGameModeAICount( aiCount, TEAM_SPECTRE )
	SetLevelAICount( aiCount, TEAM_SPECTRE )
	level.midSpecAICount[ TEAM_SPECTRE ] = level.midSpecAICount[ TEAM_IMC ] + level.midSpecAICount[ TEAM_MILITIA ]
	level.aiSquadCount = FIRETEAM_AI_SQUAD_COUNT

	// nothing for the two stock sides, even on a map whose script clears their Disable flags
	SetGameModeAICount( 0, TEAM_IMC )
	SetGameModeAICount( 0, TEAM_MILITIA )
}

// Attrition_OnPlayerOrNPCKilled for the teams of this mode: the victim is on another player team or in the neutral force
function Fireteam_OnPlayerOrNPCKilled( victim, attacker, damageInfo )
{
	if ( !( attacker.IsPlayer() ) )
		return

	local attackerTeam = attacker.GetTeam()
	local victimTeam = victim.GetTeam()

	if ( victimTeam == attackerTeam )
		return

	if ( !MultiTeam_IsPlayerTeam( attackerTeam ) )
		return

	if ( victimTeam != TEAM_SPECTRE && !MultiTeam_IsPlayerTeam( victimTeam ) )
		return

	if ( GetGameState() != eGameState.Playing )
		return

	// an auto Titan scores when it is doomed, see Fireteam_OnTitanDoomed
	if ( victim.IsTitan() && !victim.IsPlayer() )
		return

	if ( victim.IsMarvin() )
		return

	Fireteam_AddAttritionScore( attacker, GetAttritionScore( attacker, victim ) )
}

// Attrition_OnTitanDoomed for the teams of this mode
function Fireteam_OnTitanDoomed( victim, damageInfo )
{
	if ( !GamePlaying() )
		return

	local attacker = GetAttackerOrLastAttacker( victim, damageInfo )

	if ( !IsValid( attacker ) )
		return

	attacker = GetAttackerPlayerOrBossPlayer( attacker )

	if ( !IsValid( attacker ) )
		return

	if ( attacker.GetTeam() == victim.GetTeam() )
		return

	if ( !MultiTeam_IsPlayerTeam( attacker.GetTeam() ) )
		return

	Fireteam_AddAttritionScore( attacker, ATTRITION_SCORE_TITAN )
}

// The points go to the player and to his team, with the Attrition point popup
function Fireteam_AddAttritionScore( player, scoreVal )
{
	if ( scoreVal <= 0 )
		return

	local event = ScoreEventFromName( "AttritionPoints" )
	Remote.CallFunction_NonReplay( player, "ServerCallback_PointSplash", event.GetInt(), null, scoreVal )

	MultiTeam_AddTeamScore( player.GetTeam(), scoreVal )
	player.SetAssaultScore( player.GetAssaultScore() + scoreVal )
}
