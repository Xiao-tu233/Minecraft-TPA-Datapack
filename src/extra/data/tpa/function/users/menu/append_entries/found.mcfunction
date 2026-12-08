# Parent function:  tpa:users/menu/append_entries

execute if data storage tpa:tpa temp.users.result{vacant:1b} run function tpa:users/menu/append_entries/missing
execute unless data storage tpa:tpa temp.users.result{vacant:1b} run data modify storage tpa:tpa temp.users.menu_user_entries append from storage tpa:tpa temp.users.result
execute unless data storage tpa:tpa temp.users.result{vacant:1b} unless score #users.start_index tpa.variables = #users.start_index tpa.variables run scoreboard players operation #users.start_index tpa.variables = #users.menu.uid tpa.variables
execute unless data storage tpa:tpa temp.users.result{vacant:1b} run scoreboard players operation #users.end_index tpa.variables = #users.menu.uid tpa.variables
