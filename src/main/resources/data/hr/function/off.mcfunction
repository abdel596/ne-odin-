scoreboard players set #enabled hr.sys 0
execute as @e[type=neodin:watcher] run function hr:watcher/remove
tellraw @a {"text":"[Не один] выключен. Пока что.","color":"dark_red"}
