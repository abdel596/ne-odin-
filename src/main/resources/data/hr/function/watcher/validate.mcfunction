# Ставим Наблюдателя на землю; если места нет — тихо убираем
tag @s remove hr.new
scoreboard players set @s hr.life 0
function hr:watcher/settle
execute at @s unless block ~ ~ ~ #hr:passable run return run function hr:watcher/remove
execute at @s unless block ~ ~1 ~ #hr:passable run return run function hr:watcher/remove
execute at @s unless block ~ ~2 ~ #hr:passable run return run function hr:watcher/remove
execute at @s if block ~ ~-1 ~ #hr:passable run return run function hr:watcher/remove
execute at @s if block ~ ~-1 ~ minecraft:water run return run function hr:watcher/remove
execute at @s run tp @s ~ ~ ~ facing entity @p eyes
