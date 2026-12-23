# Called by: (Player) Any OP, quoted by: tpa:users/set_name/confirm

scoreboard players operation #menu.uid tpa.variables = @s tpa.uid
function tpa:menu/mark

data remove storage tpa:tpa temp.input
data remove storage tpa:tpa temp.users.input
data remove storage tpa:tpa temp.users.candidate
data remove storage tpa:tpa temp.users.result
data modify storage tpa:tpa temp.users.input.uid set from storage tpa:tpa menu[{marked:1b}].buttons[1].operation.users.set_name.apply
function tpa:users/get
execute if score #users.result tpa.variables matches 1 if data storage tpa:tpa menu[{marked:1b}].input run function tpa:users/set_name/apply/user_exists
execute unless score #users.result tpa.variables matches 1 run function tpa:users/set_name/apply/failed