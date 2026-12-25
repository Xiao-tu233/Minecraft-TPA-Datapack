scoreboard players set #menu.current_uid tpa.variables 0
execute store result score #menu.mark.current_uid tpa.variables run data get storage tpa:tpa menu[0].uid
execute if score #menu.mark.target_uid tpa.variables = #menu.mark.current_uid tpa.variables run data modify storage tpa:tpa menu[0].mark set from storage tpa:tpa temp.menu.mark.input.mark_symbol

data modify storage tpa:tpa menu append from storage tpa:tpa menu[0]
data remove storage tpa:tpa menu[0]
execute unless data storage tpa:tpa menu[0].sentinel run function tpa:menu/scan/loop
