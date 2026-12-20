execute if score @s hr.steps matches 6..7 rotated ~ 0 positioned ^ ^ ^-8 run playsound minecraft:block.gravel.step player @s ~ ~ ~ 1 0.7
execute if score @s hr.steps matches 4..5 rotated ~ 0 positioned ^ ^ ^-6 run playsound minecraft:block.gravel.step player @s ~ ~ ~ 1 0.7
execute if score @s hr.steps matches 2..3 rotated ~ 0 positioned ^ ^ ^-4 run playsound minecraft:block.gravel.step player @s ~ ~ ~ 1 0.7
execute if score @s hr.steps matches 1 rotated ~ 0 positioned ^ ^ ^-1.5 run playsound minecraft:block.gravel.step player @s ~ ~ ~ 1 0.6
scoreboard players remove @s hr.steps 1
