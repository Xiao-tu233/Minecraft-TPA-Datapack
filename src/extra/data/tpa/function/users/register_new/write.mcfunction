scoreboard players operation #users.uid tpa.variables = #users.move.to tpa.variables
data modify storage tpa:tpa temp.users.write set from storage tpa:tpa temp.users.candidate
execute if data storage tpa:tpa temp.users_edit.selected.record{vacant:1b} run scoreboard players set #users.mode tpa.variables 4
execute if data storage tpa:tpa temp.users_edit.selected.record{vacant:1b} run function tpa:users/scan
execute unless data storage tpa:tpa temp.users_edit.selected.record run function tpa:users/add/append
execute if score #users.result tpa.variables matches 1 if score #users.move.to tpa.variables >= #global_current tpa.uid run scoreboard players operation #global_current tpa.uid = #users.move.to tpa.variables
execute if score #users.result tpa.variables matches 1 if score #users.move.to tpa.variables = #global_current tpa.uid run scoreboard players add #global_current tpa.uid 1
