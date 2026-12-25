# Parent function: tpa:users/ensure

data remove storage tpa:tpa temp.name
function tpa:get_name

scoreboard players set #users.ensure.name_changed tpa.variables 0
data modify storage tpa:tpa temp.users.ensure.previous_name set from storage tpa:tpa users[{marked:1b}].name
execute store result score #users.ensure.name_changed tpa.variables run data modify storage tpa:tpa temp.users.ensure.previous_name set from storage tpa:tpa temp.name
execute if score #users.ensure.name_changed tpa.variables matches 1 run data modify storage tpa:tpa users[{marked:1b}].previous_names append from storage tpa:tpa users[{marked:1b}].name
data modify storage tpa:tpa users[{marked:1b}].name set from storage tpa:tpa temp.name

execute store result score @s tpa.uid run data get storage tpa:tpa users[{marked:1b}].uid