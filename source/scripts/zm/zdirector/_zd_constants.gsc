zd_constants_init()
{
    level.zd_version = "1.0.0";
    level.zd_project_id = "zdirector";
    level.zd_creator = "PingusWasHere";
    level.zd_map = tolower( getdvar( #"mapname" ) );
}

zd_clamp( value, minimum, maximum )
{
    if ( value < minimum )
        return minimum;
    if ( value > maximum )
        return maximum;
    return value;
}

