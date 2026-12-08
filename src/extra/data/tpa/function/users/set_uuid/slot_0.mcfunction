scoreboard players set #users.ui.slot tpa.variables 0
scoreboard players set #users.ui.action tpa.variables 3
execute if entity @s[type=minecraft:player] if score @s tpa.uid matches 1.. run function tpa:users/ui/select
