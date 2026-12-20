scoreboard players remove @s hr.fake 1
execute if score @s hr.fake matches 0 run tellraw @s {"translate":"multiplayer.player.left","with":["Herobrine"],"color":"yellow"}
