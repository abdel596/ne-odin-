scoreboard players remove @s hr.life 1
tp @s ~ ~ ~ facing entity @p eyes
execute if score @s hr.life matches ..0 run function hr:watcher/vanish
