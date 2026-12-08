# Reopening claims the shared input mailbox, while other admins keep staged drafts.
data modify storage tpa:tpa temp.users_ui.edit set value {}
data modify storage tpa:tpa temp.users_ui.edit.selected set from storage tpa:tpa temp.users_edit.selected
execute store result storage tpa:tpa temp.users_ui.edit.action int 1 run scoreboard players get #users.ui.action tpa.variables
data remove storage tpa:tpa temp.users_mailbox
scoreboard players operation #users.input_owner tpa.variables = @s tpa.uid
function tpa:users/ui/save
execute if score #users.ui.action tpa.variables matches 7 run function tpa:users/edit/pick
execute unless score #users.ui.action tpa.variables matches 7 run function tpa:users/edit/input
