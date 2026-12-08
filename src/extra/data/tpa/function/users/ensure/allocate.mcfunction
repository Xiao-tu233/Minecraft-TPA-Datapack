scoreboard players operation @s tpa.uid = #global_current tpa.uid
scoreboard players add #global_current tpa.uid 1
execute if score #debug_mode tpa.config matches 1 run tellraw @a ["[§bTPA§r] §6Debug§r: assigned UID ", {score:{name:"@s", objective:"tpa.uid"}}, " to ", {selector:"@s"}]
execute if data storage tpa:tpa temp.name run function tpa:users/ensure/add
