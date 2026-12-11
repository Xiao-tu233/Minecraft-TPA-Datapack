# Public: replace one player's current menu snapshot.
# Inputs:
#   #menu.uid          player UID
#   temp.menu.buttons  complete List[compound] of up to 50 button records
#
# The UID is written from the scoreboard so callers do not need a dynamic NBT path.
# A missing temp.menu.buttons is treated as an empty button list.

data modify storage tpa:tpa temp.menu_record set value {}
execute store result storage tpa:tpa temp.menu_record.uid int 1 run scoreboard players get #menu.uid tpa.variables
execute if data storage tpa:tpa temp.menu.buttons run data modify storage tpa:tpa temp.menu_record.buttons set from storage tpa:tpa temp.menu.buttons
execute unless data storage tpa:tpa temp.menu.buttons run data modify storage tpa:tpa temp.menu_record.buttons set value []

scoreboard players set #menu.mode tpa.variables 1
function tpa:menu/scan
execute if score #menu.matched tpa.variables matches 0 run data modify storage tpa:tpa menu append from storage tpa:tpa temp.menu_record
data remove storage tpa:tpa temp.menu_record
