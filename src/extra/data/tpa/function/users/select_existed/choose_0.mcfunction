scoreboard players set #users.picker.choice tpa.variables 0
execute if entity @s[type=minecraft:player] if score @s tpa.uid matches 1.. run function tpa:users/edit/pick_choose
