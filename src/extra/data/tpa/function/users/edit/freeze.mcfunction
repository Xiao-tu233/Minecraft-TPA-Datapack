data modify storage tpa:tpa temp.users_ui.edit.draft set from storage tpa:tpa temp.users_edit.draft
data modify storage tpa:tpa temp.users_ui.edit.destination set from storage tpa:tpa temp.users_edit.destination
function tpa:users/ui/save
execute if score #users.input_owner tpa.variables = @s tpa.uid run scoreboard players reset #users.input_owner tpa.variables
function tpa:users/edit/preview
