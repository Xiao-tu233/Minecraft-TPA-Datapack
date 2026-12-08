scoreboard players set #users.ui.slot tpa.variables 4
scoreboard players set #users.ui.action tpa.variables 1
execute if entity @s[type=minecraft:player] if score @s tpa.uid matches 1.. run function tpa:users/ui/select
