schedule function hr:second 20t
execute unless score #enabled hr.sys matches 1 run return 0
# счётчик 0..4 для редких действий
scoreboard players add #s5 hr.sys 1
execute if score #s5 hr.sys matches 5.. run scoreboard players set #s5 hr.sys 0
execute as @e[type=minecraft:marker,tag=hr.altar,tag=!hr.used] at @s run function hr:shrine/altar_second
execute as @a[gamemode=!spectator] at @s run function hr:player_second
