# Only an explicit name-only reservation is eligible for first-join claiming.
data modify storage tpa:tpa temp.users.input.name set from storage tpa:tpa temp.name
scoreboard players set #users.mode tpa.variables 7
function tpa:users/scan
execute if score #users.result tpa.variables matches 1 run function tpa:users/ensure/bind
execute if score #users.result tpa.variables matches 2.. run function tpa:users/ensure/conflict
