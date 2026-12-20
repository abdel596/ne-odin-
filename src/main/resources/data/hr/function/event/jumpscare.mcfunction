# Редкий скример: Наблюдатель прямо перед лицом
effect give @s minecraft:darkness 4 0 true
execute rotated ~ 0 positioned ^ ^ ^2.5 run summon neodin:watcher ~ ~ ~ {Tags:["hr.watcher","hr.scare"],NoAI:1b,Silent:1b,Invulnerable:1b}
execute as @e[type=neodin:watcher,tag=hr.scare,tag=!hr.init] run scoreboard players set @s hr.life 25
tag @e[type=neodin:watcher,tag=hr.scare,tag=!hr.init] add hr.init
playsound minecraft:entity.enderman.scream hostile @s ~ ~ ~ 1 0.5
playsound minecraft:entity.enderman.stare hostile @s ~ ~ ~ 1 0.7
