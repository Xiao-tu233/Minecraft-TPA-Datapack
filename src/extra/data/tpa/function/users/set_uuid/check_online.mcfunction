# Prevent detaching a currently online owner or binding an online account.
execute store result score #users.uid tpa.variables run data get storage tpa:tpa temp.users.candidate.uid
scoreboard players set #users.uuid_online tpa.variables 0
execute as @a if score @s tpa.uid = #users.uid tpa.variables run scoreboard players set #users.uuid_online tpa.variables 1
execute as @a run function tpa:users/set_uuid/compare_online
execute if score #users.uuid_online tpa.variables matches 1 run scoreboard players set #users.result tpa.variables 4
execute if score #users.uuid_online tpa.variables matches 0 run function tpa:users/set_uuid/check_uuid
