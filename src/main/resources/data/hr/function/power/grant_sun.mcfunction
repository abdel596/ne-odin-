scoreboard players set @s hr.p_sun 1
title @s times 10 70 20
title @s subtitle {"text":"Огонь не жжёт. Нежить рядом с тобой горит. Тьма отступает.","color":"gold"}
title @s title {"text":"Благословение Солнца","color":"yellow","bold":true}
execute at @s run playsound minecraft:ui.toast.challenge_complete master @s ~ ~ ~ 1 1
execute at @s run particle minecraft:totem_of_undying ~ ~1 ~ 0.5 1 0.5 0.5 150
