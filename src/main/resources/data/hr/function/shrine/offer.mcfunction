# Выполняется от имени алтаря, позиция — над постаментом
kill @e[type=minecraft:item,distance=..1.5]
tag @s add hr.used
execute if entity @s[tag=hr.a_sun] as @p run function hr:power/grant_sun
execute if entity @s[tag=hr.a_storm] as @p run function hr:power/grant_storm
execute if entity @s[tag=hr.a_deep] as @p run function hr:power/grant_deep
execute if entity @s[tag=hr.a_eye] as @p run function hr:power/grant_eye
execute if entity @s[tag=hr.a_void] as @p run function hr:power/grant_void
