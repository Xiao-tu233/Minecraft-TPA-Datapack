# Parent function: tpa:on_join
# Resolve UUID once per join. The scoreboard is the runtime UID cache.
function tpa:get_name
data remove storage tpa:tpa temp.users_join
data modify storage tpa:tpa temp.users.input set value {}
data modify storage tpa:tpa temp.users.input.uuid set from entity @s UUID
data modify storage tpa:tpa temp.users_join.uuid set from storage tpa:tpa temp.users.input.uuid
scoreboard players set #users.join.uid tpa.variables 0
execute store result score #users.join.uid tpa.variables run scoreboard players get @s tpa.uid
function tpa:users/find_uuid
scoreboard players operation #users.join.lookup tpa.variables = #users.result tpa.variables
execute if score #debug_mode tpa.config matches 1 run tellraw @a ["[§bTPA§r] §6Debug§r: users/ensure UUID lookup for ", {selector: "@s"}, " returned ", {score: {name: "#users.join.lookup", objective: "tpa.variables"}}, "; cached UID: ", {score: {name: "#users.join.uid", objective: "tpa.variables"}}]
execute if score #users.join.lookup tpa.variables matches 1 run function tpa:users/ensure/bind
execute if score #users.join.lookup tpa.variables matches 0 if score @s tpa.uid matches 1.. run function tpa:users/ensure/by_uid
execute if score #users.join.lookup tpa.variables matches 0 unless score @s tpa.uid matches 1.. if data storage tpa:tpa temp.name run function tpa:users/ensure/by_name
execute if score #users.join.lookup tpa.variables matches 2.. if score #debug_mode tpa.config matches 1 run tellraw @a ["[§bTPA§r] §6Debug§r: could not bind users record for ", {selector: "@s"}, "; check duplicate UUIDs, UIDs or the users storage."]
execute unless score @s tpa.uid matches 1.. run scoreboard players operation #users.join.lookup tpa.variables = #users.result tpa.variables
execute unless score @s tpa.uid matches 1.. if score #users.join.lookup tpa.variables matches 0 run function tpa:users/ensure/allocate
execute if score #debug_mode tpa.config matches 1 run tellraw @a ["[§bTPA§r] §6Debug§r: users/ensure completed for ", {selector: "@s"}, "; runtime UID: ", {score: {name: "@s", objective: "tpa.uid"}}]
