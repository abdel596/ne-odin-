scoreboard players set @s hr.p_void 1
damage @s 6 minecraft:magic
title @s times 10 70 20
title @s subtitle {"text":"Сила и стойкость за кровь. Ночами Пустота голодна — и ты тоже.","color":"red"}
title @s title {"text":"Дар Пустоты","color":"dark_red","bold":true}
execute at @s run playsound minecraft:entity.wither.spawn hostile @s ~ ~ ~ 0.6 0.5
execute at @s run particle minecraft:squid_ink ~ ~1 ~ 0.5 1 0.5 0.1 120
effect give @s minecraft:darkness 6 0 true
tellraw @s {"text":"Оно теперь знает твоё имя.","color":"dark_gray","italic":true}
