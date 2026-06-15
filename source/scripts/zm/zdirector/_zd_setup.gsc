zd_setup_init()
{
    level.zd_setup_locked = 0;
    level.zd_setup_complete = 0;
    level.zd_seed_preset_index = 0;
    level.zd_setup_difficulty = 1;
    level.zd_setup_contracts_enabled = level.zd_config.contracts_enabled;
    level.zd_setup_active_challenge = level.zd_challenge.id;
}

zd_setup_player_monitor()
{
    self endon( "disconnect" );
    self notify( "zd_setup_restart" );
    self endon( "zd_setup_restart" );

    if ( !isdefined( self.zd_setup_menu_row ) )
        self.zd_setup_menu_row = 0;

    self disableweapons();

    for ( ;; )
    {
        if ( !isdefined( level.zd_setup_complete ) || level.zd_setup_complete )
        {
            self enableweapons();
            return;
        }

        if ( self adsbuttonpressed() )
        {
            self.zd_setup_menu_row--;
            if ( self.zd_setup_menu_row < 0 )
                self.zd_setup_menu_row = 4;
            wait 0.25;
        }
        else if ( self attackbuttonpressed() )
        {
            self.zd_setup_menu_row++;
            if ( self.zd_setup_menu_row > 4 )
                self.zd_setup_menu_row = 0;
            wait 0.25;
        }
        else if ( self usebuttonpressed() )
        {
            self zd_setup_menu_select();
            wait 0.3;
        }
        else if ( self meleebuttonpressed() )
        {
            if ( self.zd_setup_menu_row == 4 )
            {
                zd_setup_start_run( self );
                wait 0.6;
            }
            else
            {
                self.zd_setup_menu_row = 4;
                wait 0.25;
            }
        }

        wait 0.05;
    }
}

zd_setup_menu_select()
{
    if ( self.zd_setup_menu_row == 0 )
    {
        zd_setup_apply_seed( zd_setup_next_preset_seed() );
        zd_broadcast( "^2Seed selected: " + level.zd_seed_text );
    }
    else if ( self.zd_setup_menu_row == 1 )
    {
        zd_setup_cycle_challenge();
        zd_broadcast( "^5Challenge selected: " + level.zd_challenge.name );
    }
    else if ( self.zd_setup_menu_row == 2 )
    {
        zd_setup_cycle_difficulty();
        zd_broadcast( "^6Difficulty selected: " + zd_setup_difficulty_name() );
    }
    else if ( self.zd_setup_menu_row == 3 )
    {
        level.zd_setup_contracts_enabled = !level.zd_setup_contracts_enabled;
        if ( level.zd_setup_contracts_enabled )
            zd_broadcast( "^2Contracts enabled" );
        else
            zd_broadcast( "^1Contracts disabled" );
    }
    else if ( self.zd_setup_menu_row == 4 )
    {
        zd_setup_start_run( self );
    }
}

zd_setup_apply_seed( seed_text )
{
    if ( isdefined( level.zd_setup_complete ) && level.zd_setup_complete )
        return;

    level.zd_config.seed_text = seed_text;
    setdvar( "zd_seed", seed_text );
    zd_rng_init();
    zd_challenges_init();
    level.zd_setup_active_challenge = level.zd_challenge.id;
}

zd_setup_next_preset_seed()
{
    level.zd_seed_preset_index++;
    if ( level.zd_seed_preset_index > 4 )
        level.zd_seed_preset_index = 1;

    if ( level.zd_seed_preset_index == 1 )
        return "ZD1-RED-RUN";
    if ( level.zd_seed_preset_index == 2 )
        return "ZD1-NIGHTMARE";
    if ( level.zd_seed_preset_index == 3 )
        return "ZD1-COOP-CHAOS";
    return "ZD1-PINGUS";
}

zd_setup_cycle_challenge()
{
    if ( level.zd_setup_active_challenge < 0 )
        level.zd_setup_active_challenge = 0;

    level.zd_setup_active_challenge++;
    if ( level.zd_setup_active_challenge > 3 )
        level.zd_setup_active_challenge = 0;

    zd_setup_set_challenge( level.zd_setup_active_challenge );
}

zd_setup_set_challenge( challenge_id )
{
    level.zd_challenge = spawnstruct();
    level.zd_challenge.id = challenge_id;
    level.zd_challenge.completed = 0;
    level.zd_challenge.failed = 0;
    level.zd_challenge.start_round = 1;
    level.zd_challenge.start_headshots = zd_team_stat( "headshots" );
    level.zd_challenge.start_kills = zd_team_stat( "kills" );
    level.zd_challenge.start_downs = zd_team_stat( "downs" );

    if ( isdefined( level.round_number ) )
        level.zd_challenge.start_round = level.round_number;

    level.zd_challenge.name = zd_challenge_name( challenge_id );
    level.zd_challenge.target = zd_challenge_target( challenge_id );
    level.zd_setup_active_challenge = challenge_id;
}

zd_setup_cycle_difficulty()
{
    level.zd_setup_difficulty++;
    if ( level.zd_setup_difficulty > 2 )
        level.zd_setup_difficulty = 0;
}

zd_setup_difficulty_name()
{
    if ( level.zd_setup_difficulty == 0 )
        return "Chill";
    if ( level.zd_setup_difficulty == 2 )
        return "Nightmare";
    return "Standard";
}

zd_setup_contracts_text()
{
    if ( level.zd_setup_contracts_enabled )
        return "^2Enabled";
    return "^1Disabled";
}

zd_setup_row_text( row, label, value, selected_row )
{
    prefix = "^7  ";
    suffix = "";
    if ( row == selected_row )
    {
        prefix = "^3> ";
        suffix = " ^3<";
    }

    return prefix + label + "^7: " + value + suffix;
}

zd_setup_menu_text( selected_row )
{
    text = "";
    text += zd_setup_row_text( 0, "Seed", "^3" + level.zd_seed_text, selected_row ) + "\n";
    text += zd_setup_row_text( 1, "Challenge", "^5" + level.zd_challenge.name, selected_row ) + "\n";
    text += zd_setup_row_text( 2, "Difficulty", "^6" + zd_setup_difficulty_name(), selected_row ) + "\n";
    text += zd_setup_row_text( 3, "Contracts", zd_setup_contracts_text(), selected_row ) + "\n";
    text += zd_setup_row_text( 4, "Start Run", "^2READY", selected_row );
    return text;
}

zd_setup_summary_text()
{
    return "^7Seed ^3" + level.zd_seed_text + "\n^7Challenge ^5" + level.zd_challenge.name + "\n^7Difficulty ^6" + zd_setup_difficulty_name() + "\n^7Contracts " + zd_setup_contracts_text();
}

zd_setup_start_run( player )
{
    if ( isdefined( level.zd_setup_complete ) && level.zd_setup_complete )
        return;

    level.zd_setup_complete = 1;
    level.zd_setup_locked = 1;
    level.zd_config.contracts_enabled = level.zd_setup_contracts_enabled;

    if ( level.zd_setup_difficulty == 0 )
        level.zd_pressure = 25;
    else if ( level.zd_setup_difficulty == 2 )
        level.zd_pressure = 65;
    else
        level.zd_pressure = 40;

    zd_setup_unfreeze_players();
    zd_broadcast( "^2Zombies Director run starts in 3" );
    wait 1;
    zd_broadcast( "^2Zombies Director run starts in 2" );
    wait 1;
    zd_broadcast( "^2Zombies Director run starts in 1" );
    wait 1;
    zd_broadcast( "^1Zombies ^3Director ^7started by " + player.name );
    level notify( "zd_setup_complete" );
}

zd_setup_unfreeze_players()
{
    if ( !isdefined( level.players ) )
        return;

    for ( i = 0; i < level.players.size; i++ )
    {
        if ( isdefined( level.players[i] ) )
            level.players[i] enableweapons();
    }
}
