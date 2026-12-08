execute unless data storage tpa:tpa temp.users_edit.selected.record run data modify storage tpa:tpa users append from storage tpa:tpa temp.users_move.destination
scoreboard players set #users.move.advance tpa.variables 0
execute if score #users.move.to tpa.variables >= #global_current tpa.uid run scoreboard players set #users.move.advance tpa.variables 1
execute if score #users.move.advance tpa.variables matches 1 run scoreboard players operation #global_current tpa.uid = #users.move.to tpa.variables
execute if score #users.move.advance tpa.variables matches 1 run scoreboard players add #global_current tpa.uid 1
scoreboard players set #users.move.inspect tpa.variables 0
execute if data storage tpa:tpa home[0] run data modify storage tpa:tpa temp.users_move.entries set from storage tpa:tpa home
execute if data storage tpa:tpa home[0] run function tpa:users/set_uid/remap_list
execute if data storage tpa:tpa home[0] run data modify storage tpa:tpa home set from storage tpa:tpa temp.users_move.entries
execute if data storage tpa:tpa home_pages[0] run data modify storage tpa:tpa temp.users_move.entries set from storage tpa:tpa home_pages
execute if data storage tpa:tpa home_pages[0] run function tpa:users/set_uid/remap_list
execute if data storage tpa:tpa home_pages[0] run data modify storage tpa:tpa home_pages set from storage tpa:tpa temp.users_move.entries
execute if data storage tpa:tpa back[0] run data modify storage tpa:tpa temp.users_move.entries set from storage tpa:tpa back
execute if data storage tpa:tpa back[0] run function tpa:users/set_uid/remap_list
execute if data storage tpa:tpa back[0] run data modify storage tpa:tpa back set from storage tpa:tpa temp.users_move.entries
execute if data storage tpa:tpa users_pages[0] run data modify storage tpa:tpa temp.users_move.entries set from storage tpa:tpa users_pages
execute if data storage tpa:tpa users_pages[0] run function tpa:users/set_uid/remap_list
execute if data storage tpa:tpa users_pages[0] run data modify storage tpa:tpa users_pages set from storage tpa:tpa temp.users_move.entries
execute if data storage tpa:tpa warp[0].pages[0] run data modify storage tpa:tpa temp.users_move.entries set from storage tpa:tpa warp[0].pages
execute if data storage tpa:tpa warp[0].pages[0] run function tpa:users/set_uid/remap_list
execute if data storage tpa:tpa warp[0].pages[0] run data modify storage tpa:tpa warp[0].pages set from storage tpa:tpa temp.users_move.entries
function tpa:users/set_uid/invalidate_requests
scoreboard players set #users.edit.applied tpa.variables 1
