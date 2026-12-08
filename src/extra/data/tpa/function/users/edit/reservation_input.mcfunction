# Accept a name, a native UUID, or both. Never store unchecked extra keys.
data modify storage tpa:tpa temp.users_edit.draft set value {pending:1b, previous_names:[]}
data modify storage tpa:tpa temp.users_edit.draft.uid set from storage tpa:tpa temp.users_edit.selected.uid
scoreboard players set #users.edit.name_valid tpa.variables 0
execute if data storage tpa:tpa temp.users_edit.input.name run function tpa:users/edit/reservation_name
scoreboard players set #users.edit.uuid_valid tpa.variables 0
execute if data storage tpa:tpa temp.users_edit.input.uuid run data modify storage tpa:tpa temp.users_edit.uuid_input set from storage tpa:tpa temp.users_edit.input.uuid
execute if data storage tpa:tpa temp.users_edit.input.uuid run function tpa:users/edit/validate_uuid
execute if score #users.edit.uuid_valid tpa.variables matches 1 run data modify storage tpa:tpa temp.users_edit.draft.uuid set from storage tpa:tpa temp.users_edit.uuid_input
execute if score #users.edit.uuid_valid tpa.variables matches 1 run scoreboard players set #users.edit.valid tpa.variables 1
execute if score #users.edit.name_valid tpa.variables matches 1 run scoreboard players set #users.edit.valid tpa.variables 1
execute if data storage tpa:tpa temp.users_edit.input.name unless score #users.edit.name_valid tpa.variables matches 1 run scoreboard players set #users.edit.valid tpa.variables 0
execute if data storage tpa:tpa temp.users_edit.input.uuid unless score #users.edit.uuid_valid tpa.variables matches 1 run scoreboard players set #users.edit.valid tpa.variables 0
