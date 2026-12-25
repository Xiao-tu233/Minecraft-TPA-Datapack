# Creates a new profile of menu for a player, and mark it as well
# Input: temp.menu.mark.input {uid: int}

data remove storage tpa:tpa menu[{marked:1b}].marked
data modify storage tpa:tpa menu append value {marked: 1b}
execute store result storage tpa:tpa menu[{marked:1b}].uid int 1 run scoreboard players get #menu.uid tpa.variables