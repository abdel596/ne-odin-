# Плохое место (рядом с игроком, на листве, в воде/лаве) — отменяем
execute if entity @a[distance=..15] run return run kill @s
execute if block ~ ~-1 ~ #minecraft:leaves run return run kill @s
execute if block ~ ~-1 ~ minecraft:water run return run kill @s
execute if block ~ ~-1 ~ minecraft:lava run return run kill @s
execute if block ~ ~ ~ minecraft:water run return run kill @s
execute if block ~ ~ ~ minecraft:lava run return run kill @s
tag @s remove hr.new
execute if entity @s[tag=hr.a_sun] run function hr:shrine/build/sun
execute if entity @s[tag=hr.a_storm] run function hr:shrine/build/storm
execute if entity @s[tag=hr.a_deep] run function hr:shrine/build/deep
execute if entity @s[tag=hr.a_eye] run function hr:shrine/build/eye
execute if entity @s[tag=hr.a_void] run function hr:shrine/build/void
execute as @p store result score @s hr.scd run random value 420..840
# Подсказка игроку
execute if entity @s[tag=hr.a_sun] run tellraw @p {"text":"Где-то рядом в небо бьёт золотой свет. Кто-то ждёт подношения.","color":"gold","italic":true}
execute if entity @s[tag=hr.a_storm] run tellraw @p {"text":"Воздух пахнет грозой. Неподалёку искрит медный храм.","color":"aqua","italic":true}
execute if entity @s[tag=hr.a_deep] run tellraw @p {"text":"Из глубины доносится низкий гул. Иди на звук. Вниз.","color":"dark_aqua","italic":true}
execute if entity @s[tag=hr.a_eye] run tellraw @p {"text":"Оно открыло глаз. Оно ждёт тебя. Ищи фиолетовый столп.","color":"dark_purple","italic":true}
execute if entity @s[tag=hr.a_void] run tellraw @p {"text":"Под тобой что-то треснуло. Пустота зовёт. Иди на звук.","color":"dark_red","italic":true}
