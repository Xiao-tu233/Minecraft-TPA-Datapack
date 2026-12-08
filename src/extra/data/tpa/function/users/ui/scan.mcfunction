execute unless data storage tpa:tpa temp.users_ui_states run data modify storage tpa:tpa temp.users_ui_states set value []
data modify storage tpa:tpa temp.users_ui_states append value {sentinel: 1b}
execute unless data storage tpa:tpa temp.users_ui_states[0].sentinel run function tpa:users/ui/scan_loop
data remove storage tpa:tpa temp.users_ui_states[0]
