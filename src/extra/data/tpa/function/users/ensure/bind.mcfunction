# Parent function: tpa:users/ensure, tpa:users/ensure/check_name, tpa:users/ensure/by_uid
# UUID matches win over stale scoreboard UIDs, including after an offline swap.
execute store result score #users.join.uid tpa.variables run data get storage tpa:tpa temp.users.result.uid
scoreboard players set #users.join.occupied tpa.variables 0
execute unless score @s tpa.uid = #users.join.uid tpa.variables as @a[scores={tpa.is_online=1}] if score @s tpa.uid = #users.join.uid tpa.variables run scoreboard players set #users.join.occupied tpa.variables 1
execute if score #debug_mode tpa.config matches 1 run tellraw @a ["[§bTPA§r] §6Debug§r: matched users record UID ", {score: {name: "#users.join.uid", objective: "tpa.variables"}}, "; occupied by another online player: ", {score: {name: "#users.join.occupied", objective: "tpa.variables"}}]
scoreboard players set #users.join.refresh tpa.variables 1
execute if score #users.join.occupied tpa.variables matches 0 if data storage tpa:tpa temp.users.result.name if data storage tpa:tpa temp.name unless data storage tpa:tpa temp.users.result{pending:1b} if data storage tpa:tpa temp.users.result.uuid run function tpa:users/ensure/compare_name
execute if score #users.join.occupied tpa.variables matches 0 unless data storage tpa:tpa temp.users.result.uuid if data storage tpa:tpa temp.name run function tpa:users/ensure/update
execute if score #users.join.occupied tpa.variables matches 0 if score #users.join.refresh tpa.variables matches 1 if data storage tpa:tpa temp.name run function tpa:users/ensure/update
execute if score #users.join.occupied tpa.variables matches 0 run scoreboard players operation @s tpa.uid = #users.join.uid tpa.variables
execute if score #users.join.occupied tpa.variables matches 1 run function tpa:users/ensure/conflict
execute if score #debug_mode tpa.config matches 1 if score #users.join.occupied tpa.variables matches 0 if score @s tpa.uid = #users.join.uid tpa.variables run tellraw @a ["[§bTPA§r] §6Debug§r: bound ", {selector: "@s"}, " to users record UID ", {score: {name: "@s", objective: "tpa.uid"}}]
