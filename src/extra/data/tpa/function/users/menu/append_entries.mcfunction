# Parent function: tpa:users/menu

scoreboard players add #users.menu.uid tpa.variables 1
data remove storage tpa:tpa temp.users.mark.input
execute store result storage tpa:tpa temp.users.mark.input.uid int 1 run scoreboard players get #users.menu.uid tpa.variables
function tpa:users/mark

execute if data storage tpa:tpa users[{marked:1b}] run function tpa:users/menu/append_entries/found
execute unless data storage tpa:tpa users[{marked:1b}] run function tpa:users/menu/append_entries/missing