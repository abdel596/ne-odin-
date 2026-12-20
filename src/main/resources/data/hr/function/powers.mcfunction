tellraw @s {"text":"— Твои силы —","color":"dark_red"}
execute if score @s hr.p_sun matches 1 run tellraw @s {"text":"☀ Благословение Солнца","color":"gold"}
execute if score @s hr.p_storm matches 1 run tellraw @s {"text":"⚡ Дар Бури","color":"aqua"}
execute if score @s hr.p_deep matches 1 run tellraw @s {"text":"◈ Дар Глубин","color":"dark_aqua"}
execute if score @s hr.p_eye matches 1 run tellraw @s {"text":"👁 Око Наблюдателя (проклятие: Оно приходит чаще)","color":"dark_purple"}
execute if score @s hr.p_void matches 1 run tellraw @s {"text":"✖ Дар Пустоты (проклятие: ночной голод, Оно приходит чаще)","color":"dark_red"}
