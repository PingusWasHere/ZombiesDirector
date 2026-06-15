#include maps\mp\gametypes_zm\_hud_util;
#include scripts\zm\zdirector\_zd_constants;
#include scripts\zm\zdirector\_zd_config;
#include scripts\zm\zdirector\_zd_logging;
#include scripts\zm\zdirector\_zd_rng;
#include scripts\zm\zdirector\_zd_state;
#include scripts\zm\zdirector\_zd_pressure;
#include scripts\zm\zdirector\_zd_challenges;
#include scripts\zm\zdirector\_zd_setup;
#include scripts\zm\zdirector\_zd_contracts;
#include scripts\zm\zdirector\_zd_upgrades;
#include scripts\zm\zdirector\_zd_mutations;
#include scripts\zm\zdirector\_zd_hud;
#include scripts\zm\zdirector\_zd_players;

main()
{
    // Custom script entry point documented by Plutonium.
}

init()
{
    if ( isdefined( level.zd_initialized ) )
        return;

    level.zd_initialized = 1;
    zd_constants_init();
    zd_config_init();

    if ( !level.zd_config.enabled )
        return;

    zd_state_init();
    zd_rng_init();
    zd_challenges_init();
    zd_setup_init();
    zd_contracts_init();
    zd_upgrades_init();
    zd_mutations_init();
    level.zd_pressure = 40;
    zd_players_init();
    level thread zd_pressure_monitor();
    level thread zd_round_monitor();

    zd_log_info( "Zombies Director 1.0.0 initialized by PingusWasHere." );
}

zd_round_monitor()
{
    level endon( "game_ended" );

    for ( ;; )
    {
        level waittill( "start_of_round" );
        if ( !isdefined( level.zd_setup_complete ) || !level.zd_setup_complete )
        {
            zd_state_set( "SETUP" );
            while ( !isdefined( level.zd_setup_complete ) || !level.zd_setup_complete )
                wait 0.25;
        }

        zd_state_set( "ACTIVE_ROUND" );
        zd_contracts_begin_round();

        level waittill( "end_of_round" );
        level.zd_vote_open = 0;
        zd_contracts_end_round();
        zd_challenges_end_round();
        zd_state_set( "ROUND_TRANSITION" );
    }
}
