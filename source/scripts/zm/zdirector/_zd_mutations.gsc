zd_mutations_init()
{
    level.zd_active_mutations = 0;
}

zd_mutation_try_spawn()
{
    if ( !level.zd_config.mutations_enabled || level.zd_config.safe_mode )
        return;
    if ( !isdefined( level.round_number ) )
        return;
    if ( level.round_number < level.zd_config.mutation_start_round )
        return;
    if ( level.zd_active_mutations >= 1 )
        return;

    zombies = getaiarray( level.zombie_team );
    for ( i = 0; i < zombies.size; i++ )
    {
        zombie = zombies[i];
        if ( isdefined( zombie ) && isalive( zombie ) && !isdefined( zombie.zd_mutation ) )
        {
            zombie.zd_mutation = "tank";
            zombie.maxhealth = zombie.maxhealth * 2;
            zombie.health = zombie.maxhealth;
            level.zd_active_mutations++;
            zombie thread zd_mutation_tank_lifecycle();
            zd_broadcast( "^5Tank mutation detected" );
            return;
        }
    }
}

zd_mutation_tank_lifecycle()
{
    self waittill( "death" );
    if ( level.zd_active_mutations > 0 )
        level.zd_active_mutations--;
}
