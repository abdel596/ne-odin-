execute store result score @s hr.cd run random value 90..240
execute store result score @s hr.rand run random value 1..100
execute if score @s hr.rand matches 1..20 run return run function hr:event/footsteps
execute if score @s hr.rand matches 21..32 run return run function hr:event/cave
execute if score @s hr.rand matches 33..48 run return run function hr:event/watcher
execute if score @s hr.rand matches 49..57 run return run function hr:event/knock
execute if score @s hr.rand matches 58..65 run return run function hr:event/hiss
execute if score @s hr.rand matches 66..75 run return run function hr:event/heartbeat
execute if score @s hr.rand matches 76..85 run return run function hr:event/whisper
execute if score @s hr.rand matches 86..92 run return run function hr:event/torches
execute if score @s hr.rand matches 93..96 run return run function hr:event/fakejoin
execute if score @s hr.rand matches 97..100 run return run function hr:event/jumpscare
