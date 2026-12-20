# Длящиеся эффекты
execute if score @s hr.steps matches 1.. run function hr:fx/step
execute if score @s hr.heart matches 1.. run function hr:fx/heart
execute if score @s hr.fake matches 1.. run function hr:fx/fake

# Силы богов и сущностей
execute if score @s hr.p_sun matches 1 run function hr:power/tick_sun
execute if score @s hr.p_storm matches 1 run function hr:power/tick_storm
execute if score @s hr.p_deep matches 1 run function hr:power/tick_deep
execute if score @s hr.p_eye matches 1 run function hr:power/tick_eye
execute if score @s hr.p_void matches 1 run function hr:power/tick_void

# Кулдаун событий (первые 2 минуты — спокойно)
execute unless score @s hr.cd matches -2147483648.. run scoreboard players set @s hr.cd 120
scoreboard players remove @s hr.cd 1
execute if score @s hr.cd matches ..0 run function hr:try_event

# Святилища (первое — минут через 4)
execute unless score @s hr.scd matches -2147483648.. run scoreboard players set @s hr.scd 240
scoreboard players remove @s hr.scd 1
execute if score @s hr.scd matches ..0 run function hr:shrine/try
