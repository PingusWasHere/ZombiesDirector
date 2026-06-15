zd_config_init()
{
    level.zd_config = spawnstruct();
    level.zd_config.fs_game = tolower( getdvar( "fs_game" ) );
    level.zd_config.enabled = zd_dvar_int( "zd_enabled", 1, 0, 1 );
    level.zd_config.force_enabled = zd_dvar_int( "zd_force_enabled", 0, 0, 1 );
    level.zd_config.debug = zd_dvar_int( "zd_debug", 0, 0, 1 );
    level.zd_config.director_enabled = zd_dvar_int( "zd_director_enabled", 1, 0, 1 );
    level.zd_config.contracts_enabled = zd_dvar_int( "zd_contracts_enabled", 1, 0, 1 );
    level.zd_config.mutations_enabled = zd_dvar_int( "zd_mutations_enabled", 1, 0, 1 );
    level.zd_config.upgrades_enabled = zd_dvar_int( "zd_upgrades_enabled", 1, 0, 1 );
    level.zd_config.vote_duration = zd_dvar_int( "zd_vote_duration", 10, 5, 30 );
    level.zd_config.mutation_start_round = zd_dvar_int( "zd_mutation_start_round", 3, 1, 100 );
    level.zd_config.pressure_min = zd_dvar_int( "zd_pressure_min", 0, 0, 100 );
    level.zd_config.pressure_max = zd_dvar_int( "zd_pressure_max", 100, 0, 100 );
    level.zd_config.safe_mode = zd_dvar_int( "zd_safe_mode", 0, 0, 1 );
    level.zd_config.seed_text = getdvar( #"zd_seed" );

    if ( level.zd_config.pressure_min > level.zd_config.pressure_max )
    {
        level.zd_config.pressure_min = 0;
        level.zd_config.pressure_max = 100;
    }

    if ( !zd_mod_is_loaded() )
        level.zd_config.enabled = 0;
}

zd_mod_is_loaded()
{
    if ( isdefined( level.zd_config.force_enabled ) && level.zd_config.force_enabled )
        return 1;

    fs_game = level.zd_config.fs_game;
    if ( fs_game == "mods/zm_zdirector" || fs_game == "mods\\zm_zdirector" )
        return 1;
    if ( fs_game == "mods/zdirector" || fs_game == "mods\\zdirector" )
        return 1;

    return 0;
}

zd_dvar_int( name, default_value, minimum, maximum )
{
    value_string = getdvar( name );
    if ( value_string == "" )
    {
        setdvar( name, default_value );
        return default_value;
    }

    value = int( value_string );
    if ( value < minimum || value > maximum )
    {
        setdvar( name, default_value );
        return default_value;
    }
    return value;
}
