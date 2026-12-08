data modify storage tpa:tpa temp.users_edit set from storage tpa:tpa temp.users_ui.edit
data modify storage tpa:tpa temp.users_edit.destination set from storage tpa:tpa temp.users_edit.selected
data remove storage tpa:tpa temp.users_edit.selected
execute if score #users.picker.choice tpa.variables matches 0 run data modify storage tpa:tpa temp.users_edit.selected.record set from storage tpa:tpa temp.users_ui.edit.choices[0]
execute if score #users.picker.choice tpa.variables matches 1 run data modify storage tpa:tpa temp.users_edit.selected.record set from storage tpa:tpa temp.users_ui.edit.choices[1]
execute if score #users.picker.choice tpa.variables matches 2 run data modify storage tpa:tpa temp.users_edit.selected.record set from storage tpa:tpa temp.users_ui.edit.choices[2]
execute if score #users.picker.choice tpa.variables matches 3 run data modify storage tpa:tpa temp.users_edit.selected.record set from storage tpa:tpa temp.users_ui.edit.choices[3]
execute if score #users.picker.choice tpa.variables matches 4 run data modify storage tpa:tpa temp.users_edit.selected.record set from storage tpa:tpa temp.users_ui.edit.choices[4]
execute if data storage tpa:tpa temp.users_edit.selected.record.uid run function tpa:users/edit/pick_freeze
