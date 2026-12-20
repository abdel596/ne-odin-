summon minecraft:marker ~ ~ ~ {Tags:["hr.altar","hr.new","hr.a_void"]}
spreadplayers ~ ~ 1 40 under 30 false @e[type=minecraft:marker,tag=hr.new]
execute as @e[type=minecraft:marker,tag=hr.new] at @s run function hr:shrine/check
