# Parent function: tpa:users/set_name/confirm

data remove storage tpa:tpa temp.menu.mark.input
execute store result storage tpa:tpa temp.menu.mark.input.uid int 1 run scoreboard players get @s tpa.uid
function tpa:menu/mark

scoreboard players set #users.set_name.slot tpa.variables -1
execute store result score #users.index tpa.variables run data get storage tpa:tpa menu[{marked:1b}].buttons[0].operation.users.set_name
function tpa:users/set_name