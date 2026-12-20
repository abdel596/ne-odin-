execute if score @s hr.rand matches 1 unless score @s hr.p_deep matches 1 run return run function hr:shrine/spawn_deep
execute unless score @s hr.p_void matches 1 run return run function hr:shrine/spawn_void
execute unless score @s hr.p_deep matches 1 run function hr:shrine/spawn_deep
