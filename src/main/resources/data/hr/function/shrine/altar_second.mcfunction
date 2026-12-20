# Столп частиц, видный издалека
execute if entity @s[tag=hr.a_sun] run particle minecraft:end_rod ~ ~8 ~ 0.05 6 0.05 0.01 30 force
execute if entity @s[tag=hr.a_storm] run particle minecraft:electric_spark ~ ~8 ~ 0.1 6 0.1 0.05 40 force
execute if entity @s[tag=hr.a_deep] run particle minecraft:glow ~ ~3 ~ 0.5 2 0.5 0.01 20 force
execute if entity @s[tag=hr.a_eye] run particle minecraft:reverse_portal ~ ~8 ~ 0.1 6 0.1 0.01 60 force
execute if entity @s[tag=hr.a_void] run particle minecraft:squid_ink ~ ~2 ~ 0.6 1.5 0.6 0.01 15 force

# Звук-маяк для подземных алтарей
execute if score #s5 hr.sys matches 0 if entity @s[tag=hr.a_deep] run playsound minecraft:block.beacon.ambient ambient @a ~ ~ ~ 3 0.5
execute if score #s5 hr.sys matches 0 if entity @s[tag=hr.a_void] run playsound minecraft:block.portal.ambient ambient @a ~ ~ ~ 3 0.5

# Подсказка, когда игрок рядом
execute if entity @s[tag=hr.a_sun] run title @a[distance=..7] actionbar {"text":"☀ Алтарь Солнца — положи золотой слиток","color":"gold"}
execute if entity @s[tag=hr.a_storm] run title @a[distance=..7] actionbar {"text":"⚡ Храм Бури — положи медный слиток","color":"aqua"}
execute if entity @s[tag=hr.a_deep] run title @a[distance=..7] actionbar {"text":"◈ Глубинный алтарь — положи алмаз","color":"dark_aqua"}
execute if entity @s[tag=hr.a_eye] run title @a[distance=..7] actionbar {"text":"👁 Око Наблюдателя — отдай жемчуг Края","color":"dark_purple"}
execute if entity @s[tag=hr.a_void] run title @a[distance=..7] actionbar {"text":"✖ Пустотный разлом — отдай редстоун… и немного крови","color":"dark_red"}

# Проверка подношения (выброшенный предмет на постаменте)
execute unless entity @a[distance=..10] run return 0
execute if entity @s[tag=hr.a_sun] positioned ~ ~1 ~ if items entity @e[type=minecraft:item,distance=..1.5] contents minecraft:gold_ingot run return run function hr:shrine/offer
execute if entity @s[tag=hr.a_storm] positioned ~ ~1 ~ if items entity @e[type=minecraft:item,distance=..1.5] contents minecraft:copper_ingot run return run function hr:shrine/offer
execute if entity @s[tag=hr.a_deep] positioned ~ ~1 ~ if items entity @e[type=minecraft:item,distance=..1.5] contents minecraft:diamond run return run function hr:shrine/offer
execute if entity @s[tag=hr.a_eye] positioned ~ ~1 ~ if items entity @e[type=minecraft:item,distance=..1.5] contents minecraft:ender_pearl run return run function hr:shrine/offer
execute if entity @s[tag=hr.a_void] positioned ~ ~1 ~ if items entity @e[type=minecraft:item,distance=..1.5] contents minecraft:redstone run return run function hr:shrine/offer
