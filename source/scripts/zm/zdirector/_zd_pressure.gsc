zd_pressure_monitor()
{
    level endon( "game_ended" );
    for ( ;; )
    {
        if ( level.zd_config.director_enabled )
            zd_pressure_update();
        wait 1;
    }
}

zd_pressure_update()
{
    if ( !isdefined( level.players ) )
        return;

    total = 0;
    alive = 0;
    health_percent_total = 0;

    for ( i = 0; i < level.players.size; i++ )
    {
        player = level.players[i];
        if ( !isdefined( player ) )
            continue;

        total++;
        if ( isalive( player ) && player.sessionstate == "playing" )
        {
            alive++;
            max_health = 100;
            if ( isdefined( player.maxhealth ) )
                max_health = player.maxhealth;
            if ( max_health < 1 )
                max_health = 100;
            health_percent_total += int( player.health * 100 / max_health );
        }
    }

    if ( total < 1 )
        return;

    average_health = 0;
    if ( alive > 0 )
        average_health = int( health_percent_total / alive );

    round_number = 0;
    if ( isdefined( level.round_number ) )
        round_number = level.round_number;

    target = 35 + ( round_number * 2 );
    target += ( alive * 8 );
    target -= ( ( total - alive ) * 20 );
    target += int( ( average_health - 50 ) / 5 );
    target = zd_clamp( target, level.zd_config.pressure_min, level.zd_config.pressure_max );
    level.zd_pressure = int( ( level.zd_pressure * 4 + target ) / 5 );
}
