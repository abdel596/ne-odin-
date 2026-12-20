scoreboard players set @s hr.p_eye 1
title @s times 10 70 20
title @s subtitle {"text":"Ты видишь всё живое сквозь стены. Присядь — и исчезнешь. Но и Оно видит тебя.","color":"light_purple"}
title @s title {"text":"Око Наблюдателя","color":"dark_purple","bold":true}
execute at @s run playsound minecraft:entity.enderman.stare hostile @s ~ ~ ~ 1 0.5
execute at @s run particle minecraft:reverse_portal ~ ~1 ~ 0.5 1 0.5 0.5 200
effect give @s minecraft:darkness 5 0 true
tellraw @s {"text":"Теперь мы смотрим друг на друга.","color":"dark_gray","italic":true}
