function tpa:load_lang
function tpa:users/ui/read
data remove storage tpa:tpa temp.users_edit
data modify storage tpa:tpa temp.users_edit set from storage tpa:tpa temp.users_ui.edit
scoreboard players set #users.ui.valid tpa.variables 0
execute if data storage tpa:tpa temp.users_edit.draft run function tpa:users/ui/check_slot
execute if score #users.ui.valid tpa.variables matches 0 run function tpa:users/ui/stale
execute if score #users.ui.valid tpa.variables matches 1 run function tpa:users/edit/apply
