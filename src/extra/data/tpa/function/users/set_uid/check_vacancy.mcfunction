# Reject a slot that still owns UID-keyed data despite a missing index row.
scoreboard players set #users.move.inspect tpa.variables 1
execute if score #users.move.ready tpa.variables matches 1 if data storage tpa:tpa home[0] run data modify storage tpa:tpa temp.users_move.entries set from storage tpa:tpa home
execute if score #users.move.ready tpa.variables matches 1 if data storage tpa:tpa home[0] run function tpa:users/set_uid/remap_list
execute if score #users.move.ready tpa.variables matches 1 if data storage tpa:tpa back[0] run data modify storage tpa:tpa temp.users_move.entries set from storage tpa:tpa back
execute if score #users.move.ready tpa.variables matches 1 if data storage tpa:tpa back[0] run function tpa:users/set_uid/remap_list
execute if score #users.move.ready tpa.variables matches 1 if data storage tpa:tpa home_pages[0] run data modify storage tpa:tpa temp.users_move.entries set from storage tpa:tpa home_pages
execute if score #users.move.ready tpa.variables matches 1 if data storage tpa:tpa home_pages[0] run function tpa:users/set_uid/remap_list
execute if score #users.move.ready tpa.variables matches 1 if data storage tpa:tpa users_pages[0] run data modify storage tpa:tpa temp.users_move.entries set from storage tpa:tpa users_pages
execute if score #users.move.ready tpa.variables matches 1 if data storage tpa:tpa users_pages[0] run function tpa:users/set_uid/remap_list
execute if score #users.move.ready tpa.variables matches 1 if data storage tpa:tpa warp[0].pages[0] run data modify storage tpa:tpa temp.users_move.entries set from storage tpa:tpa warp[0].pages
execute if score #users.move.ready tpa.variables matches 1 if data storage tpa:tpa warp[0].pages[0] run function tpa:users/set_uid/remap_list
scoreboard players set #users.move.inspect tpa.variables 0
