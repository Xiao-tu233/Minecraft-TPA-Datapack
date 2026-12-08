function tpa:users/ui/read
scoreboard players set #users.legacy_uuid_count tpa.variables 0
execute store result score #users.legacy_uuid_count tpa.variables run data get storage tpa:tpa temp.users_ui.edit.uuid_count
data remove storage tpa:tpa temp.users_edit.uuid_check
data modify storage tpa:tpa temp.users_edit.uuid_check set from storage tpa:tpa temp.users_ui.edit.uuid_array
scoreboard players set #users.legacy_uuid_valid tpa.variables 0
execute if score #users.legacy_uuid_count tpa.variables matches 0 store success score #users.legacy_uuid_valid tpa.variables run data modify storage tpa:tpa temp.users_edit.uuid_check[0] set from storage tpa:tpa temp.users_mailbox
execute if score #users.legacy_uuid_count tpa.variables matches 1 store success score #users.legacy_uuid_valid tpa.variables run data modify storage tpa:tpa temp.users_edit.uuid_check[1] set from storage tpa:tpa temp.users_mailbox
execute if score #users.legacy_uuid_count tpa.variables matches 2 store success score #users.legacy_uuid_valid tpa.variables run data modify storage tpa:tpa temp.users_edit.uuid_check[2] set from storage tpa:tpa temp.users_mailbox
execute if score #users.legacy_uuid_count tpa.variables matches 3 store success score #users.legacy_uuid_valid tpa.variables run data modify storage tpa:tpa temp.users_edit.uuid_check[3] set from storage tpa:tpa temp.users_mailbox
execute if score #users.legacy_uuid_valid tpa.variables matches 1 run data modify storage tpa:tpa temp.users_ui.edit.uuid_array set from storage tpa:tpa temp.users_edit.uuid_check
execute if score #users.legacy_uuid_valid tpa.variables matches 1 store result storage tpa:tpa temp.users_ui.edit.uuid_count int 1 run scoreboard players add #users.legacy_uuid_count tpa.variables 1
execute if score #users.legacy_uuid_valid tpa.variables matches 0 run tellraw @s {storage: "tpa:tpa", nbt: "loaded_lang.users_edit_invalid", interpret: true}
data remove storage tpa:tpa temp.users_mailbox
function tpa:users/ui/save
function tpa:users/edit/legacy_uuid/prompt
