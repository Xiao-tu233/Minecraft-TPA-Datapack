data modify storage tpa:tpa temp.users_join.name set from storage tpa:tpa temp.users.result.name
execute store success score #users.join.refresh tpa.variables run data modify storage tpa:tpa temp.users_join.name set from storage tpa:tpa temp.name
execute if score #users.join.refresh tpa.variables matches 0 run scoreboard players operation @s tpa.uid = #users.join.uid tpa.variables
