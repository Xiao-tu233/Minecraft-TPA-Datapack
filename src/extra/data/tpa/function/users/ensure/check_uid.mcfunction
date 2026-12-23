scoreboard players set #users.join.occupied tpa.variables 0
execute if data storage tpa:tpa temp.users.result.uuid run scoreboard players set #users.join.occupied tpa.variables 1
execute if data storage tpa:tpa temp.users.result{pending:1b} run scoreboard players set #users.join.occupied tpa.variables 1
execute if data storage tpa:tpa temp.users.result{vacant:1b} run scoreboard players set #users.join.occupied tpa.variables 1
execute if score #debug_mode tpa.config matches 1 run tellraw @a ["[§bTPA§r] §6Debug§r: cached UID record occupancy state for ", {selector: "@s"}, ": ", {score: {name: "#users.join.occupied", objective: "tpa.variables"}}]
execute if score #users.join.occupied tpa.variables matches 0 run function tpa:users/ensure/bind
execute if score #users.join.occupied tpa.variables matches 1 run function tpa:users/ensure/detach
