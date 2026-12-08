# Build the picker snapshot without the generic output/menu renderer.
data modify storage tpa:tpa temp.users_picker set value {remaining:[], page:[]}
data modify storage tpa:tpa temp.users_picker.remaining set from storage tpa:tpa users
data remove storage tpa:tpa temp.users_picker.remaining[{vacant:1b}]
data remove storage tpa:tpa temp.users_picker.remaining[{pending:1b}]
scoreboard players set #users.picker.page tpa.variables 1
execute if data storage tpa:tpa temp.users_ui.edit.pick_page store result score #users.picker.page tpa.variables run data get storage tpa:tpa temp.users_ui.edit.pick_page
scoreboard players operation #users.picker.skip tpa.variables = #users.picker.page tpa.variables
scoreboard players remove #users.picker.skip tpa.variables 1
scoreboard players operation #users.picker.skip tpa.variables *= #5 tpa.variables
scoreboard players set #users.picker.count tpa.variables 0
execute if data storage tpa:tpa temp.users_picker.remaining[0] run function tpa:users/edit/pick_loop
data modify storage tpa:tpa temp.users_ui.edit.choices set from storage tpa:tpa temp.users_picker.page
function tpa:users/ui/save
function tpa:users/edit/pick/chatbar
function tpa:users/edit/pick/dialog
