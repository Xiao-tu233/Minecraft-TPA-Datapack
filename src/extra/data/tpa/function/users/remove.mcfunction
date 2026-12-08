# Public: temp.users.input.uid -> release one offline UID and set #users.result.
# Keep a vacancy marker so a stale player score cannot reclaim this UID.
# Status: 0 not found, 1 removed, 2 ambiguous, 3 invalid input/storage,
#         4 target player is currently online.
scoreboard players set #users.result tpa.variables 3
data remove storage tpa:tpa temp.users.result
scoreboard players set #users.uid tpa.variables 0
function tpa:users/get
execute if data storage tpa:tpa temp.users.result{vacant:1b} run scoreboard players set #users.result tpa.variables 0
execute if score #users.result tpa.variables matches 1 as @a if score @s tpa.uid = #users.uid tpa.variables run scoreboard players set #users.result tpa.variables 4
execute if score #users.result tpa.variables matches 1 run function tpa:users/remove/valid
