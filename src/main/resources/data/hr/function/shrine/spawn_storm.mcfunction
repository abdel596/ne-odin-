summon minecraft:marker ~ ~ ~ {Tags:["hr.altar","hr.new","hr.a_storm"]}
spreadplayers ~ ~ 1 50 false @e[type=minecraft:marker,tag=hr.new]
execute as @e[type=minecraft:marker,tag=hr.new] at @s run function hr:shrine/check
