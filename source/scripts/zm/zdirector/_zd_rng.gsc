zd_rng_init()
{
    seed_text = level.zd_config.seed_text;
    if ( seed_text == "" )
        seed_text = "ZD1-" + level.zd_map + "-" + gettime();

    level.zd_seed_text = tolower( seed_text );
    base_seed = zd_seed_hash( level.zd_seed_text + "-" + level.zd_version + "-" + level.zd_map );
    level.zd_rng = spawnstruct();
    level.zd_rng.contracts = zd_seed_stream( base_seed, 101 );
    level.zd_rng.upgrades = zd_seed_stream( base_seed, 211 );
    level.zd_rng.mutations = zd_seed_stream( base_seed, 307 );
    level.zd_rng.events = zd_seed_stream( base_seed, 401 );
    level.zd_rng.cosmetic = zd_seed_stream( base_seed, 503 );
    zd_log_info( "Seed: " + level.zd_seed_text );
}

zd_seed_hash( text )
{
    value = 104729;
    for ( i = 0; i < text.size; i++ )
    {
        value = ( value + ( zd_char_value( text[i] ) * ( i + 17 ) ) ) % 2147483;
        value = ( value * 97 + 31 ) % 2147483;
    }
    if ( value < 1 )
        value = 1;
    return value;
}

zd_char_value( character )
{
    alphabet = "abcdefghijklmnopqrstuvwxyz0123456789-_";
    character = tolower( character );
    for ( i = 0; i < alphabet.size; i++ )
    {
        if ( alphabet[i] == character )
            return i + 1;
    }
    return 39;
}

zd_seed_stream( base_seed, salt )
{
    state = ( base_seed + ( salt * 7919 ) ) % 2147483647;
    if ( state < 1 )
        state = 1;
    return state;
}

zd_rng_next( stream_name )
{
    state = level.zd_rng[stream_name];
    high = int( state / 44488 );
    low = state % 44488;
    test = ( 48271 * low ) - ( 3399 * high );
    if ( test <= 0 )
        test += 2147483647;
    level.zd_rng[stream_name] = test;
    return test;
}

zd_rng_range( stream_name, minimum, maximum )
{
    if ( maximum <= minimum )
        return minimum;
    return minimum + ( zd_rng_next( stream_name ) % ( maximum - minimum + 1 ) );
}
