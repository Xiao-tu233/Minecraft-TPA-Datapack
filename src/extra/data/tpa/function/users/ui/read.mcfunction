# Load the current player's menu snapshot and draft.
data modify storage tpa:tpa temp.users_ui set value {}
scoreboard players set #users.ui.write tpa.variables 0
function tpa:users/ui/scan
