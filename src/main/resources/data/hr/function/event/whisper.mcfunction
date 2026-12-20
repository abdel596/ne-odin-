playsound minecraft:ambient.cave ambient @s ~ ~ ~ 0.4 1.6
execute store result score @s hr.rand run random value 1..8
execute if score @s hr.rand matches 1 run return run tellraw @s {"text":"...я вижу тебя.","color":"dark_gray","italic":true}
execute if score @s hr.rand matches 2 run return run tellraw @s {"text":"Почему ты не спишь?","color":"dark_gray","italic":true}
execute if score @s hr.rand matches 3 run return run tellraw @s {"text":"Не оборачивайся.","color":"dark_gray","italic":true}
execute if score @s hr.rand matches 4 run return run tellraw @s {"text":"Ты оставил дверь открытой.","color":"dark_gray","italic":true}
execute if score @s hr.rand matches 5 run return run tellraw @s {"text":"Я был здесь раньше тебя.","color":"dark_gray","italic":true}
execute if score @s hr.rand matches 6 run return run tellraw @s {"text":"Здесь кто-то есть. И это не ты.","color":"dark_gray","italic":true}
execute if score @s hr.rand matches 7 run return run tellraw @s {"text":"Тише... оно слушает.","color":"dark_gray","italic":true}
execute if score @s hr.rand matches 8 run return run tellraw @s {"text":"Ты считал свои шаги? Их было больше.","color":"dark_gray","italic":true}
