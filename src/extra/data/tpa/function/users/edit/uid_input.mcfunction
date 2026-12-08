scoreboard players set #users.edit.destination tpa.variables 0
execute store result score #users.edit.destination tpa.variables run data get storage tpa:tpa temp.users_edit.input
execute store result storage tpa:tpa temp.users_edit.uid_check int 1 run scoreboard players get #users.edit.destination tpa.variables
execute store success score #users.edit.changed tpa.variables run data modify storage tpa:tpa temp.users_edit.uid_check set from storage tpa:tpa temp.users_edit.input
execute if score #users.edit.changed tpa.variables matches 0 if score #users.edit.destination tpa.variables matches 1.. if score #users.edit.destination tpa.variables <= #global_current tpa.uid unless score #users.edit.destination tpa.variables = #users.uid tpa.variables run function tpa:users/edit/prepare_move
