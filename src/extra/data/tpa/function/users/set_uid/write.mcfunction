# Commit both users rows in one rotation, then move the UID-keyed data.
data modify storage tpa:tpa temp.users_move.source set value {vacant:1b}
execute if score #users.move.swap tpa.variables matches 1 run data modify storage tpa:tpa temp.users_move.source set from storage tpa:tpa temp.users_edit.selected.record
data modify storage tpa:tpa temp.users_move.source.uid set from storage tpa:tpa temp.users_edit.source.uid
data modify storage tpa:tpa temp.users_move.destination set from storage tpa:tpa temp.users_edit.source.record
data modify storage tpa:tpa temp.users_move.destination.uid set from storage tpa:tpa temp.users_edit.selected.uid
scoreboard players set #users.mode tpa.variables 8
function tpa:users/scan
execute if score #users.result tpa.variables matches 0 run function tpa:users/set_uid/remap_data
