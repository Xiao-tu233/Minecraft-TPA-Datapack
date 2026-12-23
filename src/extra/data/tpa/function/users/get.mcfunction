# Public: temp.users.input.uid -> temp.users.result, #users.result.
# On a unique match, temp.users.result.online is 1b if its UID is online, else 0b.
# Status: 0 not found, 1 unique match, 2 conflict, 3 invalid input/storage.
scoreboard players set #users.result tpa.variables 3
data remove storage tpa:tpa temp.users.result
data modify storage tpa:tpa temp.users.results set value []
scoreboard players set #users.uid tpa.variables 0
execute store result score #users.uid tpa.variables run data get storage tpa:tpa temp.users.input.uid
execute if score #users.uid tpa.variables matches 1.. run function tpa:users/get/valid
execute if score #users.result tpa.variables matches 1 run function tpa:users/get/set_online
