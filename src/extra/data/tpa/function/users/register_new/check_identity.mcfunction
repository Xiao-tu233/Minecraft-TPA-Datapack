scoreboard players set #users.result tpa.variables 0
data modify storage tpa:tpa temp.users.input set value {}
execute if data storage tpa:tpa temp.users.candidate.uuid run data modify storage tpa:tpa temp.users.input.uuid set from storage tpa:tpa temp.users.candidate.uuid
execute if data storage tpa:tpa temp.users.candidate.uuid run function tpa:users/find_uuid
execute if score #users.result tpa.variables matches 1 run scoreboard players set #users.result tpa.variables 2
execute if score #users.result tpa.variables matches 0 if data storage tpa:tpa temp.users.candidate.name run function tpa:users/register_new/check_name
execute if score #users.result tpa.variables matches 0 run function tpa:users/register_new/write
execute unless score #users.result tpa.variables matches 1..3 run scoreboard players set #users.result tpa.variables 2
