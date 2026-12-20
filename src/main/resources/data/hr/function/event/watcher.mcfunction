# Наблюдатель появляется за спиной, метрах в 20
execute rotated ~ 0 positioned ^ ^ ^-20 run summon neodin:watcher ~ ~ ~ {Tags:["hr.watcher","hr.new"]}
execute as @e[type=neodin:watcher,tag=hr.new] at @s run function hr:watcher/validate
