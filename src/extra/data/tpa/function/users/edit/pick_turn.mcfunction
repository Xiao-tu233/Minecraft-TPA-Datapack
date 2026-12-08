data modify storage tpa:tpa temp.users_edit set from storage tpa:tpa temp.users_ui.edit
scoreboard players set #users.picker.page tpa.variables 1
execute if data storage tpa:tpa temp.users_ui.edit.pick_page store result score #users.picker.page tpa.variables run data get storage tpa:tpa temp.users_ui.edit.pick_page
scoreboard players operation #users.picker.page tpa.variables += #users.picker.delta tpa.variables
execute if score #users.picker.page tpa.variables matches ..0 run scoreboard players set #users.picker.page tpa.variables 1
execute store result storage tpa:tpa temp.users_ui.edit.pick_page int 1 run scoreboard players get #users.picker.page tpa.variables
function tpa:users/edit/pick
