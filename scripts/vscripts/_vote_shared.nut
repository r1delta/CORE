
function main()
{
	RegisterSignal( "EndVote" )

	level.voteAnnounceCardInfos <- {}
	Vote_CreateAnnounceCards()

	Globalize( PlayerCanVote )
	Globalize( PlayerHasAlreadyVoted )
	Globalize( PlayerVotedYes )
	Globalize( PlayerVotedNo )

	Globalize( GetPlayerVoteOption )
	Globalize( GetVoteTargetInfo )
	Globalize( GetVoteDuration )
	Globalize( GetNextVotedMode )
	Globalize( FilterCombosByVotedMode )
	Globalize( GetVotedMapCombo )
}

// -------------------------
// ---- ENEMY ANNOUNCES ----
// -------------------------
function Vote_CreateAnnounceCards()
{
	CreateVoteAnnounceCard( eVoteType.kickPlayer, "#VOTETYPE_KICK", "#VOTETYPE_KICK_DESC", "../ui/menu/items/mod_icons/slammer" )
	CreateVoteAnnounceCard( eVoteType.mapChange, "#VOTETYPE_CHANGE_LEVEL", "#VOTETYPE_CHANGE_LEVEL_DESC", "../ui/menu/items/passive_icons/run_and_gun" )
	CreateVoteAnnounceCard( eVoteType.nextMap, "#VOTETYPE_NEXT_LEVEL", "#VOTETYPE_NEXT_LEVEL_DESC", "../ui/menu/items/passive_icons/stealth_movement" )

	if ( !GetCinematicMode() )
		CreateVoteAnnounceCard( eVoteType.nextMode, "#VOTETYPE_NEXT_GAMEMODE", "#VOTETYPE_NEXT_GAMEMODE_DESC", "../ui/menu/items/mod_icons/starburst" )

	if ( GAMETYPE != COOPERATIVE )
	{
		CreateVoteAnnounceCard( eVoteType.teamScramble, "#VOTETYPE_SCRAMBLE", "#VOTETYPE_SCRAMBLE_DESC", "../ui/menu/items/mod_icons/counterweight" )
		CreateVoteAnnounceCard( eVoteType.toggleAlltalk, "#VOTETYPE_ALLTALK", "#VOTETYPE_ALLTALK_DESC", "../ui/menu/scoreboard/sb_icon_voip_party_talk" )
	}

	CreateVoteAnnounceCard( eVoteType.restartMatch, "#VOTETYPE_RESTART_MATCH", "#VOTETYPE_RESTART_MATCH_DESC", "../ui/menu/items/passive_icons/dead_mans_trigger" )
	CreateVoteAnnounceCard( eVoteType.serverCustom, "#VOTETYPE_SERVER_CUSTOM", "#VOTETYPE_SERVER_CUSTOM_DESC", "../ui/menu/items/passive_icons/icepick" )

	CreateVoteAnnounceCard( eVoteType.voteTargetInfo, "#VOTETYPE_TARGET", "#VOTETYPE_TARGET_DESC", "hud/mfd_enemy" )
	CreateVoteAnnounceCard( eVoteType.voteYes, "#YES", "#VOTETYPE_YES_DESC", "../ui/menu/r1delta/vote_yes" )
	CreateVoteAnnounceCard( eVoteType.voteNo, "#NO", "#VOTETYPE_NO_DESC", "../ui/menu/r1delta/vote_no" )
}

function CreateVoteAnnounceCard( voteTypeIdx, title, description, icon )
{
	ValidateVoteTypeIdx( voteTypeIdx )

	Assert( !( voteTypeIdx in level.voteAnnounceCardInfos ), "Already created enemy announce card for voteTypeIdx: " + voteTypeIdx )

	local table = {}
	level.voteAnnounceCardInfos[ voteTypeIdx ] <- table

	table.voteTypeIdx <- voteTypeIdx
	table.title <- title

	table.icon <- icon
	table.description <- description

	return table
}

function ValidateVoteTypeIdx( voteTypeIdx )
{
	local foundIt = false
	foreach ( aiNameKey, id in getconsttable().eVoteType )
	{
		if ( id == voteTypeIdx )
		{
			foundIt = true
			break
		}
	}
	Assert( foundIt, "Couldn't find voteTypeIdx " + voteTypeIdx + " in eVoteType enum" )
}
Globalize( ValidateVoteTypeIdx )

function PlayerCanVote( player )
{
	if ( !IsValid( player ) )
		return false

	if ( !IsVoteInProgress() )
		return false

	if ( PlayerHasAlreadyVoted( player ) )
		return false

	return true
}

function PlayerHasAlreadyVoted( player )
{
	return ( PlayerVotedYes( player ) || PlayerVotedNo( player ) )
}

function PlayerVotedYes( player )
{
	local entIndex = player.GetEntIndex()
	local playerBit = 1 << ( entIndex - 1 )

	if ( playerBit & level.nv.playersVotingYes )	// is the player bit set in the data
		return true

	return false
}

function PlayerVotedNo( player )
{
	local entIndex = player.GetEntIndex()
	local playerBit = 1 << ( entIndex - 1 )

	if ( playerBit & level.nv.playersVotingNo )	// is the player bit set in the data
		return true

	return false
}

function GetPlayerVoteOption( player )
{
	if ( PlayerVotedYes( player ) )
		return level.nv.playersVotingYes

	if ( PlayerVotedNo( player ) )
		return level.nv.playersVotingNo

	return null
}

function GetVoteTargetInfo( voteTypeID, target )
{
	local info = target
	switch ( voteTypeID )
	{
		case eVoteType.kickPlayer:
			foreach ( player in GetPlayerArray() )
			{
				if ( player.GetEntIndex() == target )
					info = player.GetPlayerName()
			}
			break

		case eVoteType.mapChange:
		case eVoteType.nextMap:
			if ( IsClient() )
				info = GetMapDisplayName( GetEntityFromEncodedEHandle( target ).GetName() )
			break

		case eVoteType.nextMode:
			if ( IsClient() )
				info = GAMETYPE_TEXT[ GetEntityFromEncodedEHandle( target ).GetName() ] //GetGameModeDisplayName
			break
	}

	return info
}

function GetVoteDuration()
{
	return GetConVarFloat( "delta_vote_timer_duration" )
}

function GetNextVotedMode()
{
	if ( GetConVarString( "delta_vote_next_mode" ) != "" && !GetCinematicMode() )
		return GetConVarString( "delta_vote_next_mode" )

	return GameRules.GetGameMode()
}

// The combos of the mode a Next Gamemode vote picked, or all of combos when no vote is pending or none of them has that
// mode. The vote is cleared once the match it picked the mode for is launched.
function FilterCombosByVotedMode( combos )
{
	local votedMode = GetConVarString( "delta_vote_next_mode" )
	if ( votedMode == "" )
		return combos

	local votedCombos = []
	foreach ( combo in combos )
	{
		if ( combo.modeName == votedMode )
			votedCombos.append( combo )
	}

	return votedCombos.len() > 0 ? votedCombos : combos
}

// The combo for the map a Next Level vote picked: one of combos on that map, else that map in the mode of the combo picked
// without the vote (a map the vote offers that the playlist does not list, or not in the voted mode). The pick is kept when
// no vote is pending, the map is not a known map, not every player owns its DLC group, or it does not have that mode.
function GetVotedMapCombo( combos, pickedCombo )
{
	local votedMap = GetConVarString( "delta_vote_next_map" )
	if ( votedMap == "" )
		return pickedCombo

	if ( !( votedMap in getconsttable().ePrivateMatchMaps ) || !ServerHasDLCMapGroupEnabled( GetDLCMapGroupForMap( votedMap ) ) )
		return pickedCombo

	local mapCombos = []
	foreach ( combo in combos )
	{
		if ( combo.mapName == votedMap )
			mapCombos.append( combo )
	}

	if ( mapCombos.len() > 0 )
		return mapCombos[ RandomInt( 0, mapCombos.len() - 1 ) ]

	if ( !MapSupportsMode( votedMap, pickedCombo.modeName ) )
	{
		printt( "Next Level vote: " + votedMap + " has no " + pickedCombo.modeName + ", keeping " + pickedCombo.mapName )
		return pickedCombo
	}

	return { index = pickedCombo.index, mapName = votedMap, modeName = pickedCombo.modeName }
}

main()
