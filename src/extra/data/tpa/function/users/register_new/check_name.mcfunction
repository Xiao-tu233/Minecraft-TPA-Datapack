data modify storage tpa:tpa temp.users.input.name set from storage tpa:tpa temp.users.candidate.name
function tpa:users/find_name
execute if score #users.result tpa.variables matches 1 run scoreboard players set #users.result tpa.variables 2
