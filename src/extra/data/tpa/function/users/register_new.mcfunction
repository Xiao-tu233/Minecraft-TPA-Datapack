# Admin write: temp.users.candidate already contains the validated reservation.
scoreboard players set #users.result tpa.variables 2
scoreboard players set #users.move.ready tpa.variables 1
execute store result score #users.move.to tpa.variables run data get storage tpa:tpa temp.users.candidate.uid
execute as @a if score @s tpa.uid = #users.move.to tpa.variables run scoreboard players set #users.move.ready tpa.variables 0
execute if score #users.move.ready tpa.variables matches 1 run function tpa:users/set_uid/check_vacancy
execute if score #users.move.ready tpa.variables matches 1 run function tpa:users/register_new/check_identity
