scoreboard players set #users.move.swap tpa.variables 0
execute if data storage tpa:tpa temp.users_edit.selected.record unless data storage tpa:tpa temp.users_edit.selected.record{vacant:1b} run scoreboard players set #users.move.swap tpa.variables 1
execute if score #users.move.swap tpa.variables matches 1 unless data storage tpa:tpa temp.users_edit.selected.record.uuid unless data storage tpa:tpa temp.users_edit.selected.record{pending:1b} run scoreboard players set #users.move.ready tpa.variables 0
execute if score #users.move.swap tpa.variables matches 0 run function tpa:users/set_uid/check_vacancy
execute if score #users.move.ready tpa.variables matches 1 run function tpa:users/set_uid/write
