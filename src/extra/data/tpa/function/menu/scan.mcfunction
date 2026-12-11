# Private: scan the per-player menu snapshot list with sentinel rotation.
# Storage records: {uid: int, buttons: List[compound]}
# Inputs:
#   #menu.uid  UID to match
#   #menu.mode  0: copy the matching record to temp.menu_record
#               1: replace the matching record from temp.menu_record
# Outputs:
#   #menu.matched  1 when a record with the requested UID was found

scoreboard players set #menu.matched tpa.variables 0
execute unless data storage tpa:tpa menu run data modify storage tpa:tpa menu set value []
data modify storage tpa:tpa menu append value {sentinel: 1b}
execute unless data storage tpa:tpa menu[0].sentinel run function tpa:menu/scan/loop
data remove storage tpa:tpa menu[0]
