# Refresh or claim the validated record and preserve the old name.
data modify storage tpa:tpa temp.users.candidate set value {}
data modify storage tpa:tpa temp.users.candidate.uid set from storage tpa:tpa temp.users.result.uid
data modify storage tpa:tpa temp.users.candidate.uuid set from storage tpa:tpa temp.users_join.uuid
data modify storage tpa:tpa temp.users.candidate.name set from storage tpa:tpa temp.name
execute if data storage tpa:tpa temp.users.result{pending:1b} run data modify storage tpa:tpa temp.users.candidate.claim_pending set value 1b
function tpa:users/set
execute if score #debug_mode tpa.config matches 1 if score #users.result tpa.variables matches 1 run tellraw @a ["[§bTPA§r] §6Debug§r: refreshed users record UID ", {score: {name: "#users.join.uid", objective: "tpa.variables"}}, " for ", {selector: "@s"}]
execute if score #debug_mode tpa.config matches 1 unless score #users.result tpa.variables matches 1 run tellraw @a ["[§bTPA§r] §6Debug§r: failed to refresh users record UID ", {score: {name: "#users.join.uid", objective: "tpa.variables"}}, " for ", {selector: "@s"}, "; result: ", {score: {name: "#users.result", objective: "tpa.variables"}}]
execute if score #users.result tpa.variables matches 1 run scoreboard players operation @s tpa.uid = #users.join.uid tpa.variables
execute unless score #users.result tpa.variables matches 1 run function tpa:users/ensure/conflict
scoreboard players set #users.join.refresh tpa.variables 0
