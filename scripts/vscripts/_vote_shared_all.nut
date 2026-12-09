
function VoteTypeNeedsTarget( voteTypeID )
{
	switch( voteTypeID )
	{
		case eVoteType.kickPlayer:
		case eVoteType.mapChange:
		case eVoteType.nextMap:
		case eVoteType.nextMode:
			return true
	}

	return false
}

function VoteTypeNeedsString( voteTypeID )
{
 	switch( voteTypeID )
	{
		case eVoteType.mapChange:
		case eVoteType.nextMap:
		case eVoteType.nextMode:
			return true
	}

	return false   
}

function CanCreateVoteOfType( voteTypeID, target, ignoreNextVoteTime = false )
{
	if ( !GetConVarBool( "delta_vote_allowed" ) )
		return false

	if ( IsVoteInProgress() )
		return false

	if ( IsServer() )
	{
		if ( Time() < level.nextTimeCanVote[voteTypeID] && !ignoreNextVoteTime )
			return false
	}

    if ( !IsUI() )
    {
	    if ( GetGameState() < eGameState.Playing || GetGameState() == eGameState.Postmatch )
	    	return false

	    if ( !IsValid( target ) && VoteTypeNeedsTarget( voteTypeID ) )
	    	return false

	    switch( voteTypeID )
	    {
	    	case eVoteType.kickPlayer:
	    		if ( target.s.voteKickImmunity == true )
	    			return false
	    		break

	    	//case eVoteType.mapChange:
	    	//	if ( !GetCurrentPlaylistMapByIndex( target ) )
	    	//		return false
	    	//	break
		
	    	case eVoteType.nextMode:
	    		if ( !ArrayContains( GetNextModeVoteOptions(), target ) )
	    			return false
	    		break
	    }
    }

	if ( GetConVarString( "mp_gamemode" ) == COOPERATIVE && ( voteTypeID == eVoteType.teamScramble || voteTypeID == eVoteType.toggleAlltalk ) )
		return false

	if ( voteTypeID == eVoteType.nextMode && GetNextModeVoteOptions().len() < 2 )
		return false

	// TEMP, they dont work yet
	if ( voteTypeID == eVoteType.kickPlayer || voteTypeID == eVoteType.teamScramble )
		return false

	return voteTypeID >= eVoteType.kickPlayer && voteTypeID < eVoteType.voteTargetInfo
}

function IsVoteInProgress()
{
    if ( IsUI() )
        return level.ui.voteInProgress

    return level.nv.voteInProgress
}

// The game modes a Next Gamemode vote can pick: those of a playlist that mixes modes (Variety Pack...). Other playlists
// only change the mode with the playlist, and the campaign plays its missions in order.
function GetNextModeVoteOptions()
{
	if ( !IsMultiGamemodePlaylist() || GetCinematicMode() )
		return []

	return GetPlaylistUniqueModes( GetCurrentPlaylistName() )
}
