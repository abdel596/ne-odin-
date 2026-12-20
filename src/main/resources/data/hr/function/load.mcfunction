scoreboard objectives add hr.sys dummy
scoreboard objectives add hr.cd dummy
scoreboard objectives add hr.rand dummy
scoreboard objectives add hr.chance dummy
scoreboard objectives add hr.steps dummy
scoreboard objectives add hr.heart dummy
scoreboard objectives add hr.fake dummy
scoreboard objectives add hr.life dummy
scoreboard objectives add hr.scd dummy
scoreboard objectives add hr.p_sun dummy
scoreboard objectives add hr.p_storm dummy
scoreboard objectives add hr.p_deep dummy
scoreboard objectives add hr.p_eye dummy
scoreboard objectives add hr.p_void dummy
execute unless score #installed hr.sys matches 1 run function hr:install
schedule clear hr:second
schedule function hr:second 20t
