data modify storage tpa:tpa temp.users_edit.name_check set string storage tpa:tpa temp.users_edit.input.name
execute store result score #users.edit.name_length tpa.variables run data get storage tpa:tpa temp.users_edit.name_check
execute store success score #users.edit.changed tpa.variables run data modify storage tpa:tpa temp.users_edit.name_check set from storage tpa:tpa temp.users_edit.input.name
execute if score #users.edit.changed tpa.variables matches 0 if score #users.edit.name_length tpa.variables matches 1..16 run scoreboard players set #users.edit.name_valid tpa.variables 1
execute if score #users.edit.name_valid tpa.variables matches 1 run data modify storage tpa:tpa temp.users_edit.draft.name set from storage tpa:tpa temp.users_edit.input.name
