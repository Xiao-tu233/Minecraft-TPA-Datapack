execute store result storage tpa:tpa temp.users_ui.owner int 1 run scoreboard players get @s tpa.uid
scoreboard players set #users.ui.write tpa.variables 1
function tpa:users/ui/scan
data modify storage tpa:tpa temp.users_ui_states append from storage tpa:tpa temp.users_ui
