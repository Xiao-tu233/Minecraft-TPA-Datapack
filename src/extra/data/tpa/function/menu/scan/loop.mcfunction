# Private: rotate one menu snapshot record and continue until the sentinel.

scoreboard players set #menu.current_uid tpa.variables -1
execute if data storage tpa:tpa menu[0].uid store result score #menu.current_uid tpa.variables run data get storage tpa:tpa menu[0].uid
scoreboard players set #menu.current_matches tpa.variables 0
execute if score #menu.current_uid tpa.variables = #menu.uid tpa.variables run scoreboard players set #menu.current_matches tpa.variables 1
execute if score #menu.current_matches tpa.variables matches 1 run function tpa:menu/scan/match

execute unless data storage tpa:tpa menu[0].sentinel run data modify storage tpa:tpa menu append from storage tpa:tpa menu[0]
data remove storage tpa:tpa menu[0]
execute unless data storage tpa:tpa menu[0].sentinel run function tpa:menu/scan/loop
