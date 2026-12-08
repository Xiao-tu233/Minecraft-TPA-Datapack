function tpa:load_lang
data modify storage tpa:tpa temp.users_edit set from storage tpa:tpa temp.users_ui.edit
execute store result score #users.ui.action tpa.variables run data get storage tpa:tpa temp.users_edit.action
data modify storage tpa:tpa temp.users_edit.input set from storage tpa:tpa temp.users_mailbox
scoreboard players set #users.ui.valid tpa.variables 0
function tpa:users/ui/check_slot
execute if score #users.ui.valid tpa.variables matches 0 run function tpa:users/ui/stale
execute if score #users.ui.valid tpa.variables matches 1 run function tpa:users/edit/validate_input
