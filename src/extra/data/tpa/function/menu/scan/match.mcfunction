# Private: handle the current record after UID matching.

scoreboard players set #menu.matched tpa.variables 1
execute if score #menu.mode tpa.variables matches 0 run data modify storage tpa:tpa temp.menu_record set from storage tpa:tpa menu[0]
execute if score #menu.mode tpa.variables matches 1 run data modify storage tpa:tpa menu[0] set from storage tpa:tpa temp.menu_record
