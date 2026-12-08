scoreboard players set #users.edit.valid tpa.variables 0
execute if score #users.ui.action tpa.variables matches 3 run function tpa:users/edit/uuid_input
execute if score #users.ui.action tpa.variables matches 4 run function tpa:users/edit/uid_input
execute if score #users.ui.action tpa.variables matches 6 run function tpa:users/edit/reservation_input
execute if score #users.edit.valid tpa.variables matches 0 run tellraw @s {storage:"tpa:tpa", nbt:"loaded_lang.users_edit_invalid", interpret:true}
execute if score #users.edit.valid tpa.variables matches 1 run function tpa:users/edit/freeze
