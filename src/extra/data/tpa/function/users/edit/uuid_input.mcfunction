data modify storage tpa:tpa temp.users_edit.uuid_input set from storage tpa:tpa temp.users_edit.input
function tpa:users/edit/validate_uuid
execute if score #users.edit.uuid_valid tpa.variables matches 1 run data modify storage tpa:tpa temp.users_edit.draft set from storage tpa:tpa temp.users_edit.uuid_input
execute if score #users.edit.uuid_valid tpa.variables matches 1 run scoreboard players set #users.edit.valid tpa.variables 1
