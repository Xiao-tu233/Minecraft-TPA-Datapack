# Only an explicit name-only reservation is eligible for first-join claiming.
execute if score #debug_mode tpa.config matches 1 run tellraw @a ["[§bTPA§r] §6Debug§r: UUID and cached UID lookup missed; checking name reservation for ", {selector: "@s"}]
data modify storage tpa:tpa temp.users.input.name set from storage tpa:tpa temp.name
scoreboard players set #users.mode tpa.variables 7
function tpa:users/scan
execute if score #debug_mode tpa.config matches 1 run tellraw @a ["[§bTPA§r] §6Debug§r: name reservation lookup status: ", {score: {name: "#users.result", objective: "tpa.variables"}}, " for ", {selector: "@s"}]
execute if score #users.result tpa.variables matches 1 run function tpa:users/ensure/bind
execute if score #users.result tpa.variables matches 2.. if score #debug_mode tpa.config matches 1 run tellraw @a ["[§bTPA§r] §6Debug§r: could not bind users record for ", {selector: "@s"}, "; check duplicate UUIDs, UIDs or the users storage."]
