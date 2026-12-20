# Пытаемся создать святилище рядом с игроком
scoreboard players set @s hr.scd 90
execute unless dimension minecraft:overworld run return 0
execute if entity @e[type=minecraft:marker,tag=hr.altar,tag=!hr.used,distance=..250] run return 0
execute store result score @s hr.rand run random value 1..2
execute unless predicate hr:sky if entity @s[y=-64,dy=114] run return run function hr:shrine/pick_under
execute if predicate hr:night run return run function hr:shrine/pick_night
function hr:shrine/pick_day
