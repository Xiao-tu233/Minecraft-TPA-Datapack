data modify storage tpa:tpa temp.users.compare set from entity @s UUID
execute store success score #users.different tpa.variables run data modify storage tpa:tpa temp.users.compare set from storage tpa:tpa temp.users.candidate.uuid
execute if score #users.different tpa.variables matches 0 run scoreboard players set #users.uuid_online tpa.variables 1
