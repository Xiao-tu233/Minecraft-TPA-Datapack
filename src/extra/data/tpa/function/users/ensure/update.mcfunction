# Refresh or claim the validated record and preserve the old name.
data modify storage tpa:tpa temp.users.candidate set value {}
data modify storage tpa:tpa temp.users.candidate.uid set from storage tpa:tpa temp.users.result.uid
data modify storage tpa:tpa temp.users.candidate.uuid set from storage tpa:tpa temp.users_join.uuid
data modify storage tpa:tpa temp.users.candidate.name set from storage tpa:tpa temp.name
execute if data storage tpa:tpa temp.users.result{pending:1b} run data modify storage tpa:tpa temp.users.candidate.claim_pending set value 1b
function tpa:users/set
execute if score #users.result tpa.variables matches 1 run scoreboard players operation @s tpa.uid = #users.join.uid tpa.variables
execute unless score #users.result tpa.variables matches 1 run function tpa:users/ensure/conflict
scoreboard players set #users.join.refresh tpa.variables 0
