# Public: mark the current menu snapshot for #menu.uid (tpa.variables).
# Result: menu[{marked:1b}] and #menu.matched (1 if found, 0 otherwise).
# Marks are temporary; use and clear the mark in the same call chain.
# Input: #menu.uid

data remove storage tpa:tpa menu[{marked:1b}].marked
scoreboard players set #menu.matched tpa.variables 0
execute if score #menu.uid tpa.variables matches 1.. if data storage tpa:tpa menu[0] run function tpa:menu/scan
