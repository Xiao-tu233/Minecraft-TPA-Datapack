data modify storage tpa:tpa temp.users.input.uid set from storage tpa:tpa temp.users.candidate.uid
function tpa:users/get
execute if data storage tpa:tpa temp.users.result{vacant:1b} run scoreboard players set #users.result tpa.variables 0
execute if score #users.result tpa.variables matches 1 run function tpa:users/set_uuid/write
