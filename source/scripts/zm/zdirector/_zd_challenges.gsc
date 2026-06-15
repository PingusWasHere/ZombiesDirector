zd_challenges_init()
{
    level.zd_challenge = spawnstruct();
    level.zd_challenge.id = zd_rng_range( "events", 0, 3 );
    level.zd_challenge.completed = 0;
    level.zd_challenge.failed = 0;
    level.zd_challenge.start_round = 1;
    level.zd_challenge.start_headshots = zd_team_stat( "headshots" );
    level.zd_challenge.start_kills = zd_team_stat( "kills" );
    level.zd_challenge.start_downs = zd_team_stat( "downs" );

    if ( isdefined( level.round_number ) )
        level.zd_challenge.start_round = level.round_number;

    level.zd_challenge.name = zd_challenge_name( level.zd_challenge.id );
    level.zd_challenge.target = zd_challenge_target( level.zd_challenge.id );
    zd_log_info( "Random challenge selected: " + level.zd_challenge.name );
}

zd_challenges_end_round()
{
    if ( !isdefined( level.zd_challenge ) || level.zd_challenge.completed || level.zd_challenge.failed )
        return;

    progress = zd_challenge_progress();
    if ( progress >= level.zd_challenge.target )
    {
        level.zd_challenge.completed = 1;
        zd_challenge_reward();
        zd_broadcast( "^2Challenge complete: " + level.zd_challenge.name );
    }
    else if ( zd_challenge_failed() )
    {
        level.zd_challenge.failed = 1;
        zd_broadcast( "^1Challenge failed: " + level.zd_challenge.name );
    }
}

zd_challenge_progress()
{
    if ( level.zd_challenge.id == 0 )
        return zd_team_stat( "headshots" ) - level.zd_challenge.start_headshots;
    if ( level.zd_challenge.id == 1 )
        return level.round_number - level.zd_challenge.start_round + 1;
    if ( level.zd_challenge.id == 2 )
        return zd_team_stat( "kills" ) - level.zd_challenge.start_kills;
    return level.zd_contract_completed;
}

zd_challenge_failed()
{
    if ( level.zd_challenge.id == 1 && zd_team_stat( "downs" ) > level.zd_challenge.start_downs )
        return 1;
    if ( level.zd_challenge.id == 0 && level.round_number >= 5 && zd_challenge_progress() < level.zd_challenge.target )
        return 1;
    return 0;
}

zd_challenge_reward()
{
    reward = 1000;
    for ( i = 0; i < level.players.size; i++ )
    {
        player = level.players[i];
        if ( isdefined( player ) )
            player maps\mp\zombies\_zm_score::add_to_player_score( reward );
    }
}

zd_challenge_name( challenge_id )
{
    if ( challenge_id == 0 )
        return "Sharpshooter";
    if ( challenge_id == 1 )
        return "Untouchable";
    if ( challenge_id == 2 )
        return "Reaper";
    return "Director's Choice";
}

zd_challenge_target( challenge_id )
{
    if ( challenge_id == 0 )
        return zd_clamp( 12 + zd_active_player_count() * 5, 15, 40 );
    if ( challenge_id == 1 )
        return 3;
    if ( challenge_id == 2 )
        return zd_clamp( 35 + zd_active_player_count() * 20, 50, 140 );
    return 2;
}
