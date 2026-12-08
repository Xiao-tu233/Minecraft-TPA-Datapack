function tpa:load_lang
function tpa:users/ui/read
data remove storage tpa:tpa temp.users_edit
execute if score #users.ui.slot tpa.variables matches 0 run data modify storage tpa:tpa temp.users_edit.selected set from storage tpa:tpa temp.users_ui.slots[0]
execute if score #users.ui.slot tpa.variables matches 1 run data modify storage tpa:tpa temp.users_edit.selected set from storage tpa:tpa temp.users_ui.slots[1]
execute if score #users.ui.slot tpa.variables matches 2 run data modify storage tpa:tpa temp.users_edit.selected set from storage tpa:tpa temp.users_ui.slots[2]
execute if score #users.ui.slot tpa.variables matches 3 run data modify storage tpa:tpa temp.users_edit.selected set from storage tpa:tpa temp.users_ui.slots[3]
execute if score #users.ui.slot tpa.variables matches 4 run data modify storage tpa:tpa temp.users_edit.selected set from storage tpa:tpa temp.users_ui.slots[4]
scoreboard players set #users.ui.valid tpa.variables 0
execute if data storage tpa:tpa temp.users_edit.selected.uid unless data storage tpa:tpa temp.users_ui.edit run function tpa:users/ui/check_slot
execute if score #users.ui.valid tpa.variables matches 0 run function tpa:users/ui/stale
execute if score #users.ui.valid tpa.variables matches 1 run function tpa:users/ui/dispatch
