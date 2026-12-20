effect give @s minecraft:fire_resistance 3 0 true
# На солнце медленно лечит (раз в 5 сек)
execute if score #s5 hr.sys matches 0 unless predicate hr:night if predicate hr:sky run effect give @s minecraft:regeneration 3 0 true
# Нежить рядом загорается
execute as @e[type=#minecraft:undead,distance=..5] run data merge entity @s {Fire:60s}
