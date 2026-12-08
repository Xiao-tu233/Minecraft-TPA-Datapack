# Rebuild the native int array, then compare NBT types as well as values.
scoreboard players set #users.edit.uuid_valid tpa.variables 0
data modify storage tpa:tpa temp.users_edit.uuid_check set value [I;0,0,0,0]
execute store result storage tpa:tpa temp.users_edit.uuid_check[0] int 1 run data get storage tpa:tpa temp.users_edit.uuid_input[0]
execute store result storage tpa:tpa temp.users_edit.uuid_check[1] int 1 run data get storage tpa:tpa temp.users_edit.uuid_input[1]
execute store result storage tpa:tpa temp.users_edit.uuid_check[2] int 1 run data get storage tpa:tpa temp.users_edit.uuid_input[2]
execute store result storage tpa:tpa temp.users_edit.uuid_check[3] int 1 run data get storage tpa:tpa temp.users_edit.uuid_input[3]
execute if data storage tpa:tpa temp.users_edit.uuid_input store success score #users.edit.uuid_valid tpa.variables run data modify storage tpa:tpa temp.users_edit.uuid_check set from storage tpa:tpa temp.users_edit.uuid_input
scoreboard players operation #users.edit.uuid_valid tpa.variables *= #-1 tpa.variables
scoreboard players add #users.edit.uuid_valid tpa.variables 1
execute unless data storage tpa:tpa temp.users_edit.uuid_input[3] run scoreboard players set #users.edit.uuid_valid tpa.variables 0
