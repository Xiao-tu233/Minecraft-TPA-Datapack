# Private: scan the per-player menu snapshot list with sentinel rotation.
# Called by tpa:menu/mark for a non-empty list.

data modify storage tpa:tpa menu append value {sentinel: 1b}
execute if data storage tpa:tpa menu[-1].sentinel run function tpa:menu/scan/loop
execute if data storage tpa:tpa menu[0].sentinel run data remove storage tpa:tpa menu[0]
