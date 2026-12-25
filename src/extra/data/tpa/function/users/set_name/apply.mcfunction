# Called by: (Player) Any OP, quoted by: tpa:users/set_name/confirm

data remove storage tpa:tpa temp.input

data remove storage tpa:tpa temp.menu.mark.input
execute store result storage tpa:tpa temp.menu.mark.input.uid int 1 run scoreboard players get @s tpa.uid
function tpa:menu/mark

data remove storage tpa:tpa temp.users.mark.input
data modify storage tpa:tpa temp.users.mark.input.uid set from storage tpa:tpa menu[{marked:1b}].buttons[1].operation.users.set_name.apply
function tpa:users/mark

execute if score #users.result tpa.variables matches 1 run function tpa:users/set_name/apply/user_exists
execute if score #users.result tpa.variables matches 0 run function tpa:users/not_found
