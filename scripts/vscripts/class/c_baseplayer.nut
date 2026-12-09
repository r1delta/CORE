C_BasePlayer.classChanged <- true
C_BasePlayer.escalation <- null // mirrored on server, filled when player spawns and sends an RCP call. Should move to just local on spawn.
C_BasePlayer.pilotAbility <- null // mirrored on server, filled when player spawns and sends an RCP call. Should move to just local on spawn.
C_BasePlayer.cv <- null

function C_BasePlayer::GetBodyType()
{
	return this.GetPlayerSettingsField( "weaponClass" )
}
RegisterClassFunctionDesc( C_BasePlayer, "GetBodyType", "Get player body type" )

function C_BasePlayer::GetDoomedState()
{
	local soul = this.GetTitanSoul()
	if ( !IsValid( soul ) )
		return 0.0

	return soul.IsDoomed()
}

function C_BasePlayer::GetKillCount()
{
	return this.GetKills()
}

function C_BasePlayer::GetDeathCount()
{
	return this.GetDeaths()
}

function C_BasePlayer::GetTitanKillCount()
{
	return this.GetTitanKills()
}

function C_BasePlayer::GetAssistCount()
{
	return this.GetAssists()
}

function C_BasePlayer::GetAssistCount()
{
	return this.GetAssists()
}

function C_BasePlayer::GetPlayerPilotSettings()
{
	return this.GetPlayerRequestedSettings()
}

function C_BasePlayer::GetPersistentVar(key)
{
	return getroottable().GetPersistentVar(key)
}


// The TFO client (-r1o_client) has no native C_BasePlayer.GetActiveBurnCardIndex;
// there no burn card reads as active.
if ( "GetActiveBurnCardIndex" in C_BasePlayer )
{
	C_BasePlayer.__GetActiveBurnCardIndex <- C_BasePlayer.GetActiveBurnCardIndex
	C_BasePlayer.GetActiveBurnCardIndex <- function()
	{
		return this.__GetActiveBurnCardIndex() - 1
	}
}
else
{
	C_BasePlayer.GetActiveBurnCardIndex <- function()
	{
		return -1
	}
}

// GetRank: the networked Ranked Play rank. R1Delta adds the native to C_BasePlayer after this script ran and the player
// entities' class was made from C_BasePlayer; that class keeps this method, which calls the native once it is there.
local nativeGetRank = ( "GetRank" in C_BasePlayer ) ? C_BasePlayer.GetRank : null
C_BasePlayer.GetRank <- function() : ( nativeGetRank )
{
	local getRank = nativeGetRank != null ? nativeGetRank : C_BasePlayer.GetRank
	return typeof getRank == "native function" ? getRank.call( this ) : 0
}

// The TFO client names R1's GetNextTitanRespawnAvailable GetTitanRespawnTime.
if ( !( "GetNextTitanRespawnAvailable" in C_BasePlayer ) )
{
	C_BasePlayer.GetNextTitanRespawnAvailable <- function()
	{
		return this.GetTitanRespawnTime()
	}
}

// R1's level is derived from XP. The TFO client's native GetLevel reads TFO's
// own level field, which an R1 server never sets, so it returns 0.
C_BasePlayer.GetLevel <- function()
{
	return GetLevelForXP( this.GetXP() )
}

function C_BasePlayer::SetIsPlayingRanked( isPlayingRanked )
{
	return getroottable().SetIsPlayingRanked(isPlayingRanked)
}

