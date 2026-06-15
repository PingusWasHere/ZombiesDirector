zd_hud_create()
{
    self endon( "disconnect" );
    self notify( "zd_hud_restart" );

    if ( isdefined( self.zd_hud_title ) )
        self.zd_hud_title destroyelem();
    if ( isdefined( self.zd_hud_status ) )
        self.zd_hud_status destroyelem();
    if ( isdefined( self.zd_hud_setup ) )
        self.zd_hud_setup destroyelem();
    if ( isdefined( self.zd_menu_bg ) )
        self.zd_menu_bg destroyelem();
    if ( isdefined( self.zd_menu_title ) )
        self.zd_menu_title destroyelem();
    if ( isdefined( self.zd_menu_rows ) )
        self.zd_menu_rows destroyelem();
    if ( isdefined( self.zd_menu_summary ) )
        self.zd_menu_summary destroyelem();
    if ( isdefined( self.zd_menu_help ) )
        self.zd_menu_help destroyelem();

    self.zd_hud_title = self createfontstring( "objective", 1.4 );
    self.zd_hud_title setpoint( "TOPRIGHT", "TOPRIGHT", -20, 38 );
    self.zd_hud_title settext( "^1ZOMBIES ^3DIRECTOR" );
    self.zd_hud_title.color = ( 1, 1, 1 );

    self.zd_hud_status = self createfontstring( "default", 1.1 );
    self.zd_hud_status setpoint( "TOPRIGHT", "TOPRIGHT", -20, 58 );

    self.zd_hud_setup = self createfontstring( "default", 1.0 );
    self.zd_hud_setup setpoint( "TOPRIGHT", "TOPRIGHT", -20, 112 );

    self.zd_menu_bg = newclienthudelem( self );
    self.zd_menu_bg.elemtype = "icon";
    self.zd_menu_bg.horzalign = "center";
    self.zd_menu_bg.vertalign = "middle";
    self.zd_menu_bg.alignx = "center";
    self.zd_menu_bg.aligny = "middle";
    self.zd_menu_bg.x = 0;
    self.zd_menu_bg.y = 0;
    self.zd_menu_bg.sort = 80;
    self.zd_menu_bg.foreground = 1;
    self.zd_menu_bg.color = ( 0, 0, 0 );
    self.zd_menu_bg.alpha = 0;
    self.zd_menu_bg setshader( "black", 520, 330 );

    self.zd_menu_title = self createfontstring( "objective", 1.8 );
    self.zd_menu_title setpoint( "CENTER", "CENTER", 0, -135 );
    self.zd_menu_title.sort = 81;
    self.zd_menu_title.alpha = 0;

    self.zd_menu_rows = self createfontstring( "default", 1.25 );
    self.zd_menu_rows setpoint( "CENTER", "CENTER", -125, -55 );
    self.zd_menu_rows.sort = 82;
    self.zd_menu_rows.alpha = 0;

    self.zd_menu_summary = self createfontstring( "default", 1.0 );
    self.zd_menu_summary setpoint( "CENTER", "CENTER", 150, -40 );
    self.zd_menu_summary.sort = 82;
    self.zd_menu_summary.alpha = 0;

    self.zd_menu_help = self createfontstring( "default", 0.95 );
    self.zd_menu_help setpoint( "CENTER", "CENTER", 0, 118 );
    self.zd_menu_help.sort = 82;
    self.zd_menu_help.alpha = 0;

    self thread zd_hud_update();
}

zd_hud_update()
{
    self endon( "disconnect" );
    self endon( "zd_hud_restart" );

    for ( ;; )
    {
        contract_text = "No contract";
        if ( isdefined( level.zd_contract ) )
            contract_text = level.zd_contract.name + " " + level.zd_contract.progress + "/" + level.zd_contract.target;

        challenge_text = "No challenge";
        if ( isdefined( level.zd_challenge ) )
            challenge_text = level.zd_challenge.name + " " + zd_challenge_progress() + "/" + level.zd_challenge.target;

        self.zd_hud_status settext( "^6Pressure ^7" + level.zd_pressure + " ^7| " + contract_text + "\n^5Challenge ^7" + challenge_text + "\n^3Seed ^7" + level.zd_seed_text );

        if ( isdefined( level.zd_setup_complete ) && !level.zd_setup_complete )
        {
            self.zd_hud_setup settext( "^2SETUP OPEN ^7Choose options, then Start Run" );
            self zd_setup_menu_show();
        }
        else
        {
            self.zd_hud_setup settext( "" );
            self zd_setup_menu_hide();
        }

        wait 0.25;
    }
}

zd_setup_menu_show()
{
    if ( !isdefined( self.zd_setup_menu_row ) )
        self.zd_setup_menu_row = 0;

    self.zd_menu_bg.alpha = 0.72;
    self.zd_menu_title.alpha = 1;
    self.zd_menu_rows.alpha = 1;
    self.zd_menu_summary.alpha = 1;
    self.zd_menu_help.alpha = 1;

    self.zd_menu_title settext( "^1ZOMBIES ^3DIRECTOR ^7SETUP" );
    self.zd_menu_rows settext( zd_setup_menu_text( self.zd_setup_menu_row ) );
    self.zd_menu_summary settext( "^2RUN CONFIG\n" + zd_setup_summary_text() );
    self.zd_menu_help settext( "^7ADS ^3Up ^7| FIRE ^3Down ^7| USE ^3Change ^7| MELEE ^2Start/Confirm" );
}

zd_setup_menu_hide()
{
    self.zd_menu_bg.alpha = 0;
    self.zd_menu_title.alpha = 0;
    self.zd_menu_rows.alpha = 0;
    self.zd_menu_summary.alpha = 0;
    self.zd_menu_help.alpha = 0;
}
