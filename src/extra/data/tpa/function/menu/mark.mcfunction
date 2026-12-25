# Input: temp.menu.mark.input: {uid: int, mark_symbol: byte}
# Output: menu[{marked:(mark_symbol, default 1b)}]

#   Mark_symbol is defaulted as 1, but you can input it to specify a different one
data remove storage tpa:tpa menu[].marked

# Default mark_symbol
data modify storage tpa:tpa temp.menu.mark.input_ set value {mark_symbol: 1b}
data modify storage tpa:tpa temp.menu.mark.input_ merge from storage tpa:tpa temp.menu.mark.input
data modify storage tpa:tpa temp.menu.mark.input set from storage tpa:tpa temp.menu.mark.input_

execute store result score #menu.mark.target_uid tpa.variables run data get storage tpa:tpa temp.menu.mark.input.uid

data modify storage tpa:tpa menu append value {sentinel: 1b}
execute unless data storage tpa:tpa menu[0].sentinel run function tpa:menu/mark/loop
data remove storage tpa:tpa menu[{sentinel:1b}]