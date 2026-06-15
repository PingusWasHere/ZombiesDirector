zd_state_init()
{
    level.zd_state = "INITIALIZING";
    level.zd_state_generation = 0;
    zd_state_set( "WAITING_FOR_PLAYERS" );
}

zd_state_set( next_state )
{
    if ( level.zd_state == next_state )
        return;

    previous_state = level.zd_state;
    level.zd_state = next_state;
    level.zd_state_generation++;
    level notify( "zd_state_changed", previous_state, next_state );
    zd_log_debug( "Etat " + previous_state + " -> " + next_state );
}

