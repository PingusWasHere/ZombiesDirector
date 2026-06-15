zd_contracts_init()
{
    level.zd_contract = undefined;
    level.zd_contract_completed = 0;
    level.zd_contract_failed = 0;
}

zd_contracts_begin_round()
{
    if ( !level.zd_config.contracts_enabled )
        return;

    zd_state_set( "CONTRACT_SELECTION" );
    level.zd_vote_open = 1;
    level.zd_vote_counts = [];
    level.zd_vote_counts[0] = 0;
    level.zd_vote_counts[1] = 0;
    level.zd_vote_counts[2] = 0;

    for ( i = 0; i < level.players.size; i++ )
    {
        if ( isdefined( level.players[i] ) )
            level.players[i] thread zd_contract_vote_input();
    }

    level thread zd_contract_finish_vote();
}

zd_contract_vote_input()
{
    self endon( "disconnect" );
    self.zd_vote = -1;

    while ( level.zd_vote_open )
    {
        vote = -1;
        if ( self usebuttonpressed() )
            vote = 0;
        else if ( self attackbuttonpressed() )
            vote = 1;
        else if ( self adsbuttonpressed() )
            vote = 2;

        if ( vote >= 0 && vote != self.zd_vote )
        {
            if ( self.zd_vote >= 0 )
                level.zd_vote_counts[self.zd_vote]--;
            self.zd_vote = vote;
            level.zd_vote_counts[vote]++;
            self iprintln( "Vote registered: " + zd_contract_name( vote ) );
            wait 0.3;
        }
        wait 0.05;
    }
}

zd_contract_finish_vote()
{
    level endon( "end_of_round" );
    wait level.zd_config.vote_duration;
    level.zd_vote_open = 0;

    winner = 0;
    highest = level.zd_vote_counts[0];
    for ( i = 1; i < 3; i++ )
    {
        if ( level.zd_vote_counts[i] > highest )
        {
            winner = i;
            highest = level.zd_vote_counts[i];
        }
        else if ( level.zd_vote_counts[i] == highest )
        {
            if ( zd_rng_range( "contracts", 0, 1 ) )
                winner = i;
        }
    }

    zd_contract_start( winner );
}

zd_contract_start( contract_id )
{
    level.zd_contract = spawnstruct();
    level.zd_contract.id = contract_id;
    level.zd_contract.name = zd_contract_name( contract_id );
    level.zd_contract.start_time = gettime();
    level.zd_contract.start_headshots = zd_team_stat( "headshots" );
    level.zd_contract.start_downs = zd_team_stat( "downs" );
    level.zd_contract.start_zombies = zd_alive_zombie_count();
    level.zd_contract.player_count = zd_active_player_count();
    level.zd_contract.round_number = 1;
    if ( isdefined( level.round_number ) )
        level.zd_contract.round_number = level.round_number;
    level.zd_contract.progress = 0;
    level.zd_contract.target = zd_contract_adaptive_target( contract_id );

    zd_state_set( "CONTRACT_ACTIVE" );
    level thread zd_contract_progress_monitor();
}

zd_contract_progress_monitor()
{
    level endon( "end_of_round" );
    while ( isdefined( level.zd_contract ) )
    {
        if ( level.zd_contract.id == 0 )
            level.zd_contract.progress = zd_team_stat( "headshots" ) - level.zd_contract.start_headshots;
        else if ( level.zd_contract.id == 1 )
            level.zd_contract.progress = int( ( gettime() - level.zd_contract.start_time ) / 1000 );
        else
            level.zd_contract.progress = zd_team_stat( "downs" ) - level.zd_contract.start_downs;
        wait 0.25;
    }
}

zd_contracts_end_round()
{
    if ( !isdefined( level.zd_contract ) )
        return;

    success = 0;
    if ( level.zd_contract.id == 0 && level.zd_contract.progress >= level.zd_contract.target )
        success = 1;
    else if ( level.zd_contract.id == 1 && level.zd_contract.progress <= level.zd_contract.target )
        success = 1;
    else if ( level.zd_contract.id == 2 && level.zd_contract.progress == 0 )
        success = 1;

    if ( success )
    {
        level.zd_contract_completed++;
        zd_contract_reward();
        if ( level.zd_config.upgrades_enabled )
            level thread zd_upgrades_offer();
    }
    else
    {
        level.zd_contract_failed++;
        zd_broadcast( "^1Contract failed: " + level.zd_contract.name );
    }

    level.zd_contract = undefined;
}

zd_contract_reward()
{
    reward = 500;
    if ( isdefined( level.zd_team_economy ) && level.zd_team_economy )
        reward = int( reward * 1.2 );

    for ( i = 0; i < level.players.size; i++ )
    {
        player = level.players[i];
        if ( isdefined( player ) )
            player maps\mp\zombies\_zm_score::add_to_player_score( reward );
    }
    zd_broadcast( "^2Contract complete: +" + reward + " points" );
}

zd_contract_name( contract_id )
{
    if ( contract_id == 0 )
        return "Head Hunter";
    if ( contract_id == 1 )
        return "Speed Round";
    return "Flawless Round";
}

zd_contract_adaptive_target( contract_id )
{
    active_zombies = level.zd_contract.start_zombies;
    players = level.zd_contract.player_count;
    round_number = level.zd_contract.round_number;

    if ( active_zombies < players * 4 )
        active_zombies = players * 4;

    if ( contract_id == 0 )
    {
        target = int( active_zombies / 2 ) + players + int( round_number / 3 );
        return zd_clamp( target, 5, 35 );
    }

    if ( contract_id == 1 )
    {
        target = 95 + ( round_number * 7 ) + ( players * 12 ) + int( active_zombies / 3 );
        return zd_clamp( target, 90, 300 );
    }

    return 0;
}

zd_active_player_count()
{
    count = 0;
    if ( !isdefined( level.players ) )
        return 1;

    for ( i = 0; i < level.players.size; i++ )
    {
        player = level.players[i];
        if ( isdefined( player ) && isalive( player ) && isdefined( player.sessionstate ) && player.sessionstate == "playing" )
            count++;
    }

    if ( count < 1 )
        count = 1;
    return count;
}

zd_alive_zombie_count()
{
    count = 0;
    if ( !isdefined( level.zombie_team ) )
        return count;

    zombies = getaiarray( level.zombie_team );
    for ( i = 0; i < zombies.size; i++ )
    {
        zombie = zombies[i];
        if ( isdefined( zombie ) && isalive( zombie ) )
            count++;
    }
    return count;
}

zd_team_stat( stat_name )
{
    total = 0;
    if ( !isdefined( level.players ) )
        return total;

    for ( i = 0; i < level.players.size; i++ )
    {
        player = level.players[i];
        if ( !isdefined( player ) )
            continue;

        if ( stat_name == "headshots" && isdefined( player.headshots ) )
            total += player.headshots;
        else if ( stat_name == "downs" && isdefined( player.downs ) )
            total += player.downs;
        else if ( stat_name == "kills" && isdefined( player.kills ) )
            total += player.kills;
        else if ( stat_name == "revives" && isdefined( player.revives ) )
            total += player.revives;
    }
    return total;
}

zd_broadcast( message )
{
    for ( i = 0; i < level.players.size; i++ )
    {
        if ( isdefined( level.players[i] ) )
            level.players[i] iprintlnbold( message );
    }
}
