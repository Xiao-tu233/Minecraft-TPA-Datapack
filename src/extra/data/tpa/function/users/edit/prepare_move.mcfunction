# Read the destination displayed in the confirmation; it is checked again at commit.
execute store result storage tpa:tpa temp.users_edit.destination.uid int 1 run scoreboard players get #users.edit.destination tpa.variables
data modify storage tpa:tpa temp.users.input.uid set from storage tpa:tpa temp.users_edit.destination.uid
function tpa:users/get
execute if score #users.result tpa.variables matches 1 run data modify storage tpa:tpa temp.users_edit.destination.record set from storage tpa:tpa temp.users.result
execute if score #users.result tpa.variables matches 0..1 run data modify storage tpa:tpa temp.users_edit.draft set from storage tpa:tpa temp.users_edit.destination.uid
execute if score #users.result tpa.variables matches 0..1 run scoreboard players set #users.edit.valid tpa.variables 1
