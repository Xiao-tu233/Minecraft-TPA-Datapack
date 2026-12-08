execute store result score #users.ui.owner tpa.variables run data get storage tpa:tpa temp.users_ui_states[0].owner
execute if score #users.ui.owner tpa.variables = @s tpa.uid if score #users.ui.write tpa.variables matches 0 run data modify storage tpa:tpa temp.users_ui set from storage tpa:tpa temp.users_ui_states[0]
execute unless score #users.ui.owner tpa.variables = @s tpa.uid run data modify storage tpa:tpa temp.users_ui_states append from storage tpa:tpa temp.users_ui_states[0]
execute if score #users.ui.owner tpa.variables = @s tpa.uid if score #users.ui.write tpa.variables matches 0 run data modify storage tpa:tpa temp.users_ui_states append from storage tpa:tpa temp.users_ui_states[0]
data remove storage tpa:tpa temp.users_ui_states[0]
execute unless data storage tpa:tpa temp.users_ui_states[0].sentinel run function tpa:users/ui/scan_loop
