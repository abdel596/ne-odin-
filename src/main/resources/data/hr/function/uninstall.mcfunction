schedule clear hr:second
execute as @e[type=neodin:watcher] run function hr:watcher/remove
kill @e[type=minecraft:marker,tag=hr.altar]
scoreboard objectives remove hr.sys
scoreboard objectives remove hr.cd
scoreboard objectives remove hr.rand
scoreboard objectives remove hr.chance
scoreboard objectives remove hr.steps
scoreboard objectives remove hr.heart
scoreboard objectives remove hr.fake
scoreboard objectives remove hr.life
scoreboard objectives remove hr.scd
scoreboard objectives remove hr.p_sun
scoreboard objectives remove hr.p_storm
scoreboard objectives remove hr.p_deep
scoreboard objectives remove hr.p_eye
scoreboard objectives remove hr.p_void
tellraw @a {"text":"[Не один] удалён. Теперь отключи датапак через /datapack disable","color":"dark_red"}
