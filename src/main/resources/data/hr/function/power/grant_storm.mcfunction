scoreboard players set @s hr.p_storm 1
title @s times 10 70 20
title @s subtitle {"text":"Ты быстрее ветра. В дождь — сильнее.","color":"aqua"}
title @s title {"text":"Дар Бури","color":"aqua","bold":true}
execute at @s run playsound minecraft:item.trident.thunder master @s ~ ~ ~ 1 1
execute at @s run particle minecraft:electric_spark ~ ~1 ~ 0.6 1 0.6 0.3 200
