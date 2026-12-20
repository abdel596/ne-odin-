# Факелы рядом гаснут (исчезают)
fill ~-10 ~-5 ~-10 ~10 ~5 ~10 minecraft:air replace minecraft:torch
fill ~-10 ~-5 ~-10 ~10 ~5 ~10 minecraft:air replace minecraft:wall_torch
playsound minecraft:block.fire.extinguish block @s ~ ~ ~ 0.8 0.6
tellraw @s {"text":"Темнота лучше. Тебе не кажется?","color":"dark_gray","italic":true}
