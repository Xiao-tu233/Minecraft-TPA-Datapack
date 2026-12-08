function tpa:users/remove
execute if score #users.result tpa.variables matches 1 run function tpa:users/menu
execute if score #users.result tpa.variables matches 4 run tellraw @s {storage: "tpa:tpa", nbt: "loaded_lang.users_edit_offline", interpret: true}
execute if score #users.result tpa.variables matches 5 run tellraw @s {storage: "tpa:tpa", nbt: "loaded_lang.users_edit_bound", interpret: true}
