data modify storage tpa:tpa temp.users_move.entries append value {sentinel:1b}
execute unless data storage tpa:tpa temp.users_move.entries[0].sentinel run function tpa:users/set_uid/remap_entry
data remove storage tpa:tpa temp.users_move.entries[0]
