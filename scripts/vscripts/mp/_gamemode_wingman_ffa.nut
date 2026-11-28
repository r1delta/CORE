// Wingman FFA: Free For All in teams of two (TEAM_SURVIVAL0 to TEAM_SURVIVAL7). Killing a Pilot of another team is one point
// for the killer's team. The first team to the score limit, or the team ahead at the time limit, wins.
// Teams, start positions, team scores and the winner are in mp/_multi_team, which Fireteam shares.
//
// From Free For All (mp/_free_for_all, mp/_gamemode_ffa) this takes the rules that do not depend on every player being alone:
// no AI and no turrets, the minimap scan of every player every ten seconds, and a point for a kill. It does not call
// SetFFABased(): that switches on the engine's player against player hostility, which knows no teammates.

const WINGMAN_FFA_SCAN_INTERVAL = 10.0		// seconds between two minimap scans
const WINGMAN_FFA_SCAN_DURATION = 3.0		// seconds ScanMinimap() shows the enemies for
const WINGMAN_FFA_FIRST_SCAN_DELAY = 5.0	// seconds into the match before the first scan

function main()
{
	IncludeFile( "mp/_multi_team" )

	AddCallback_PlayerOrNPCKilled( WingmanFFA_OnPlayerOrNPCKilled )
	AddCallback_OnPlayerRespawned( WingmanFFA_PlayerRespawned )

	file.scanInProgress <- false
}

function EntitiesDidLoad()
{
	SetupAssaultPointKeyValues()

	// no turrets, as in Free For All
	local turrets = GetNPCArrayByClass( "npc_turret_sentry" )
	foreach ( turret in turrets )
	{
		turret.DisableTurret()
	}

	// sets up the frontline for the spawn rating. No squad spawns: NPCs are off.
	thread SetupTeamDeathmatchNPCs()
	level.nv.allowNPCs = eAllowNPCs.None

	thread WingmanFFA_MinimapScanThink()
}

// One point for the team of the player who killed a Pilot of another team, himself or with what he owns (his auto Titan).
// Nothing for a suicide or for killing a teammate. The kill score events of the player are the stock ones
// ( ScoreEvent_PlayerKilled ).
function WingmanFFA_OnPlayerOrNPCKilled( victim, attacker, damageInfo )
{
	if ( !victim.IsPlayer() )
		return

	if ( GetGameState() >= eGameState.WinnerDetermined )
		return

	local scoringPlayer = GetEntityOwningPlayer( attacker )
	if ( !IsValid( scoringPlayer ) || !scoringPlayer.IsPlayer() )
		return

	if ( scoringPlayer == victim || scoringPlayer.GetTeam() == victim.GetTeam() )
		return

	if ( !MultiTeam_IsPlayerTeam( scoringPlayer.GetTeam() ) )
		return

	scoringPlayer.SetAssaultScore( scoringPlayer.GetAssaultScore() + 1 )
	MultiTeam_AddTeamScore( scoringPlayer.GetTeam(), 1 )
}

// As FFA_MinimapScanAndRemoveDropships: every living player gets a scan of the minimap at the same time, which shows him
// the players of the other teams for a moment
function WingmanFFA_MinimapScanThink()
{
	for ( ;; )
	{
		while ( GetGameState() < eGameState.Playing || TimeSpentInCurrentState() < WINGMAN_FFA_FIRST_SCAN_DELAY )
			wait 0

		foreach ( player in GetPlayerArray() )
		{
			if ( !IsAlive( player ) )
				continue

			WingmanFFA_ScanMinimap( player )
		}

		thread WingmanFFA_SetScanInProgress()

		wait WINGMAN_FFA_SCAN_INTERVAL
	}
}

function WingmanFFA_SetScanInProgress()
{
	file.scanInProgress = true
	wait WINGMAN_FFA_SCAN_DURATION
	file.scanInProgress = false
}

// A player who spawns while the others have their scan gets it too
function WingmanFFA_PlayerRespawned( player )
{
	if ( file.scanInProgress )
		WingmanFFA_ScanMinimap( player )
}

function WingmanFFA_ScanMinimap( player )
{
	// the burn card animation of the scan, once for each player (30 is its card, as in Free For All)
	if ( !( "wingmanFFAPlayedScanAnim" in player.s ) )
	{
		Remote.CallFunction_NonReplay( player, "ServerCallback_PlayerUsesBurnCard", player.GetEncodedEHandle(), 30, true )
		player.s.wingmanFFAPlayedScanAnim <- true
	}

	player.Signal( "GlobalMinimapScan" )
	thread ScanMinimap( player )
}
