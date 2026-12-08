# A forged or stale fixed command must still match the kind of slot shown.
execute if data storage tpa:tpa temp.users_edit.selected.missing if score #users.ui.action tpa.variables matches 1..5 run scoreboard players set #users.ui.action tpa.variables 0
execute if score #users.ui.action tpa.variables matches 1..5 unless data storage tpa:tpa temp.users_edit.selected.record run scoreboard players set #users.ui.valid tpa.variables 0
execute if score #users.ui.action tpa.variables matches 6..7 if data storage tpa:tpa temp.users_edit.selected.record unless data storage tpa:tpa temp.users_edit.selected.record{vacant: 1b} run scoreboard players set #users.ui.valid tpa.variables 0
execute if score #users.ui.action tpa.variables matches 1..5 if data storage tpa:tpa temp.users_edit.selected.record{vacant: 1b} run scoreboard players set #users.ui.valid tpa.variables 0
execute if score #users.ui.valid tpa.variables matches 0 run function tpa:users/ui/stale
execute if score #users.ui.valid tpa.variables matches 1 if score #users.ui.action tpa.variables matches 1..2 run function tpa:users/ui/copy
execute if score #users.ui.valid tpa.variables matches 1 if score #users.ui.action tpa.variables matches 5 run function tpa:users/ui/remove
execute if score #users.ui.valid tpa.variables matches 1 if score #users.ui.action tpa.variables matches 3..4 run function tpa:users/edit/open
execute if score #users.ui.valid tpa.variables matches 1 if score #users.ui.action tpa.variables matches 6..7 run function tpa:users/edit/open
