execute if score @s hr.rand matches 1 unless score @s hr.p_sun matches 1 run return run function hr:shrine/spawn_sun
execute unless score @s hr.p_storm matches 1 run return run function hr:shrine/spawn_storm
execute unless score @s hr.p_sun matches 1 run function hr:shrine/spawn_sun
