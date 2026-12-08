data modify storage tpa:tpa temp.users.input.uid set from storage tpa:tpa temp.users_edit.selected.uid
function tpa:users/get
execute if score #users.result tpa.variables matches 1 if data storage tpa:tpa temp.users_edit.selected.record run function tpa:users/ui/compare_slot
execute if score #users.result tpa.variables matches 1 if data storage tpa:tpa temp.users_edit.selected.missing unless data storage tpa:tpa temp.users.result{vacant:1b} run scoreboard players set #users.result tpa.variables 2
execute if score #users.result tpa.variables matches 1 unless data storage tpa:tpa temp.users_edit.selected.record unless data storage tpa:tpa temp.users_edit.selected.missing run scoreboard players set #users.result tpa.variables 2
execute if score #users.result tpa.variables matches 0 unless data storage tpa:tpa temp.users_edit.selected.record run scoreboard players set #users.ui.valid tpa.variables 1
