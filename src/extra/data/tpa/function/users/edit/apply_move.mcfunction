# Reuse the slot comparison for the second endpoint, preserving both snapshots.
data modify storage tpa:tpa temp.users_edit.source set from storage tpa:tpa temp.users_edit.selected
data modify storage tpa:tpa temp.users_edit.selected set from storage tpa:tpa temp.users_edit.destination
scoreboard players set #users.ui.valid tpa.variables 0
function tpa:users/ui/check_slot
execute if score #users.ui.valid tpa.variables matches 1 run function tpa:users/set_uid
