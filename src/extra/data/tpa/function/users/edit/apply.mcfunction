execute store result score #users.ui.action tpa.variables run data get storage tpa:tpa temp.users_edit.action
scoreboard players set #users.edit.applied tpa.variables 0
execute if score #users.ui.action tpa.variables matches 3 run function tpa:users/edit/apply_uuid
execute if score #users.ui.action tpa.variables matches 4 run function tpa:users/edit/apply_move
execute if score #users.ui.action tpa.variables matches 6 run function tpa:users/edit/apply_reservation
execute if score #users.ui.action tpa.variables matches 7 run function tpa:users/edit/apply_move
execute if score #users.edit.applied tpa.variables matches 0 run tellraw @s {storage:"tpa:tpa", nbt:"loaded_lang.users_edit_rejected", interpret:true}
execute if score #users.edit.applied tpa.variables matches 1 run function tpa:users/edit/close
