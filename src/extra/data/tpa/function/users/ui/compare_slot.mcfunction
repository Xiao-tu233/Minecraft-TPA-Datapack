data modify storage tpa:tpa temp.users_edit.compare set from storage tpa:tpa temp.users_edit.selected.record
execute store success score #users.ui.changed tpa.variables run data modify storage tpa:tpa temp.users_edit.compare set from storage tpa:tpa temp.users.result
execute if score #users.ui.changed tpa.variables matches 0 run scoreboard players set #users.ui.valid tpa.variables 1
