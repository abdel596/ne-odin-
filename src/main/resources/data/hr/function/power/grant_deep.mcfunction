scoreboard players set @s hr.p_deep 1
title @s times 10 70 20
title @s subtitle {"text":"Ты видишь во тьме, копаешь быстрее и дышишь под водой.","color":"dark_aqua"}
title @s title {"text":"Дар Глубин","color":"dark_aqua","bold":true}
execute at @s run playsound minecraft:block.conduit.activate master @s ~ ~ ~ 1 1
execute at @s run particle minecraft:glow ~ ~1 ~ 0.6 1 0.6 0.1 100
