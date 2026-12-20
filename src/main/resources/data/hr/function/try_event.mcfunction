# Шанс события растёт ночью, в темноте и под землёй
scoreboard players set @s hr.chance 10
execute if predicate hr:night run scoreboard players add @s hr.chance 25
execute if predicate hr:dark run scoreboard players add @s hr.chance 30
execute if entity @s[y=-64,dy=104] run scoreboard players add @s hr.chance 15
# Солнце защищает, сущности притягивают
execute if score @s hr.p_sun matches 1 run scoreboard players remove @s hr.chance 15
execute if score @s hr.p_eye matches 1 run scoreboard players add @s hr.chance 20
execute if score @s hr.p_void matches 1 run scoreboard players add @s hr.chance 20

scoreboard players set @s hr.cd 25
execute store result score @s hr.rand run random value 1..100
execute if score @s hr.rand <= @s hr.chance run function hr:event/pick
