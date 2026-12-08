function tpa:users/ui/read
scoreboard players set #users.legacy_uuid_count tpa.variables 0
execute store result score #users.legacy_uuid_count tpa.variables run data get storage tpa:tpa temp.users_ui.edit.uuid_count
execute if score #users.legacy_uuid_count tpa.variables matches 4 run function tpa:users/edit/legacy_uuid/apply_valid
execute unless score #users.legacy_uuid_count tpa.variables matches 4 run tellraw @s {storage: "tpa:tpa", nbt: "loaded_lang.users_edit_invalid", interpret: true}
