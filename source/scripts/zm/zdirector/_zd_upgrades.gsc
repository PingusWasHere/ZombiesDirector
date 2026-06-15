zd_upgrades_init()
{
    level.zd_team_economy = 0;
}

zd_upgrades_offer()
{
    zd_state_set( "UPGRADE_SELECTION" );
    zd_broadcast( "Upgrade: USE=Headshot Specialist, FIRE=Field Medic, ADS=Team Economy" );
    wait 1;

    selected = -1;
    timeout = gettime() + 8000;
    while ( selected < 0 && gettime() < timeout )
    {
        for ( i = 0; i < level.players.size; i++ )
        {
            player = level.players[i];
            if ( !isdefined( player ) )
                continue;
            if ( player usebuttonpressed() )
                selected = 0;
            else if ( player attackbuttonpressed() )
                selected = 1;
            else if ( player adsbuttonpressed() )
                selected = 2;
        }
        wait 0.05;
    }

    if ( selected < 0 )
        selected = zd_rng_range( "upgrades", 0, 2 );
    zd_upgrade_apply( selected );
}

zd_upgrade_apply( upgrade_id )
{
    if ( upgrade_id == 0 )
    {
        for ( i = 0; i < level.players.size; i++ )
        {
            player = level.players[i];
            if ( isdefined( player ) )
            {
                player.zd_headshot_specialist = 1;
                player thread zd_upgrade_stat_rewards();
            }
        }
        zd_broadcast( "^2Upgrade: Headshot Specialist" );
    }
    else if ( upgrade_id == 1 )
    {
        for ( i = 0; i < level.players.size; i++ )
        {
            player = level.players[i];
            if ( isdefined( player ) )
            {
                player.zd_field_medic = 1;
                player thread zd_upgrade_stat_rewards();
            }
        }
        zd_broadcast( "^2Upgrade: Field Medic" );
    }
    else
    {
        level.zd_team_economy = 1;
        zd_broadcast( "^2Upgrade: Team Economy" );
    }
}

zd_upgrade_stat_rewards()
{
    self endon( "disconnect" );
    self notify( "zd_upgrade_monitor_restart" );
    self endon( "zd_upgrade_monitor_restart" );
    last_headshots = 0;
    last_revives = 0;
    if ( isdefined( self.headshots ) )
        last_headshots = self.headshots;
    if ( isdefined( self.revives ) )
        last_revives = self.revives;

    for ( ;; )
    {
        current_headshots = last_headshots;
        current_revives = last_revives;
        if ( isdefined( self.headshots ) )
            current_headshots = self.headshots;
        if ( isdefined( self.revives ) )
            current_revives = self.revives;

        if ( isdefined( self.zd_headshot_specialist ) && current_headshots > last_headshots )
            self maps\mp\zombies\_zm_score::add_to_player_score( ( current_headshots - last_headshots ) * 25 );
        if ( isdefined( self.zd_field_medic ) && current_revives > last_revives )
            self maps\mp\zombies\_zm_score::add_to_player_score( ( current_revives - last_revives ) * 250 );

        last_headshots = current_headshots;
        last_revives = current_revives;
        wait 0.25;
    }
}
