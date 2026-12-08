execute store result score #users.move.current tpa.variables run data get storage tpa:tpa temp.users_move.entries[0].uid
execute if score #users.move.inspect tpa.variables matches 1 if score #users.move.current tpa.variables = #users.move.to tpa.variables run scoreboard players set #users.move.ready tpa.variables 0
execute if score #users.move.inspect tpa.variables matches 0 if score #users.move.current tpa.variables = #users.move.from tpa.variables store result storage tpa:tpa temp.users_move.entries[0].uid int 1 run scoreboard players get #users.move.to tpa.variables
execute if score #users.move.inspect tpa.variables matches 0 if score #users.move.swap tpa.variables matches 1 if score #users.move.current tpa.variables = #users.move.to tpa.variables store result storage tpa:tpa temp.users_move.entries[0].uid int 1 run scoreboard players get #users.move.from tpa.variables
data modify storage tpa:tpa temp.users_move.entries append from storage tpa:tpa temp.users_move.entries[0]
data remove storage tpa:tpa temp.users_move.entries[0]
execute unless data storage tpa:tpa temp.users_move.entries[0].sentinel run function tpa:users/set_uid/remap_entry
