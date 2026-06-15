zd_log_info( message )
{
    println( "[ZD][INFO] " + message );
}

zd_log_warn( message )
{
    println( "[ZD][WARN] " + message );
    level.zd_last_warning = message;
}

zd_log_debug( message )
{
    if ( isdefined( level.zd_config ) && level.zd_config.debug )
        println( "[ZD][DEBUG] " + message );
}

