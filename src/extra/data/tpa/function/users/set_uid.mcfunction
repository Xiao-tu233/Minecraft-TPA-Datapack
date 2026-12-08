# Internal write after confirming both current slot snapshots.
scoreboard players set #users.edit.applied tpa.variables 0
execute store result score #users.move.from tpa.variables run data get storage tpa:tpa temp.users_edit.source.uid
execute store result score #users.move.to tpa.variables run data get storage tpa:tpa temp.users_edit.selected.uid
scoreboard players set #users.move.ready tpa.variables 1
execute unless data storage tpa:tpa temp.users_edit.source.record.uuid run scoreboard players set #users.move.ready tpa.variables 0
execute as @a if score @s tpa.uid = #users.move.from tpa.variables run scoreboard players set #users.move.ready tpa.variables 0
execute as @a if score @s tpa.uid = #users.move.to tpa.variables run scoreboard players set #users.move.ready tpa.variables 0
execute if score #users.move.ready tpa.variables matches 1 run function tpa:users/set_uid/destination
