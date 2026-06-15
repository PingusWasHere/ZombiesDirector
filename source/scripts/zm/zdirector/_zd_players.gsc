zd_players_init()
{
    level thread zd_player_connect_monitor();
    level thread zd_existing_player_monitor();
    level thread zd_mutation_monitor();
}

zd_player_connect_monitor()
{
    level endon( "game_ended" );
    for ( ;; )
    {
        level waittill( "connected", player );
        zd_player_ensure_spawn_monitor( player );
    }
}

zd_existing_player_monitor()
{
    level endon( "game_ended" );

    for ( ;; )
    {
        players = getplayers();
        for ( i = 0; i < players.size; i++ )
        {
            zd_player_ensure_spawn_monitor( players[i] );
            if ( isalive( players[i] ) )
                players[i] zd_player_activate();
        }
        wait 1;
    }
}

zd_player_ensure_spawn_monitor( player )
{
    if ( isdefined( player.zd_spawn_monitor_started ) && player.zd_spawn_monitor_started )
        return;

    player.zd_spawn_monitor_started = 1;
    player thread zd_player_spawn_monitor();
}

zd_player_spawn_monitor()
{
    self endon( "disconnect" );
    for ( ;; )
    {
        self waittill( "spawned_player" );
        self zd_player_activate();
    }
}

zd_player_activate()
{
    if ( isdefined( self.zd_player_active ) && self.zd_player_active )
        return;

    self.zd_player_active = 1;
    self thread zd_hud_create();
    self thread zd_setup_player_monitor();
    self iprintlnbold( "^1Zombies ^3Director ^7loaded by PingusWasHere" );
}

zd_mutation_monitor()
{
    level endon( "game_ended" );
    for ( ;; )
    {
        zd_mutation_try_spawn();
        wait 2;
    }
}
