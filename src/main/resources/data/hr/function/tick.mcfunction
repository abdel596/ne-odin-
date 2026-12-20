execute unless score #enabled hr.sys matches 1 run return 0
# Поведение обычного Наблюдателя — в коде мода. Здесь только скример (у него NoAI).
execute as @e[type=neodin:watcher,tag=hr.scare] at @s run function hr:watcher/tick
