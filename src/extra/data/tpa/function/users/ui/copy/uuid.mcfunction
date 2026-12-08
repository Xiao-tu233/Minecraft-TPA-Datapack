execute if data storage tpa:tpa temp.users_edit.selected.record.uuid[0] run function tpa:users/ui/copy/uuid/part_0
execute if data storage tpa:tpa temp.users_edit.selected.record.uuid[1] run function tpa:users/ui/copy/uuid/part_1
execute if data storage tpa:tpa temp.users_edit.selected.record.uuid[2] run function tpa:users/ui/copy/uuid/part_2
execute if data storage tpa:tpa temp.users_edit.selected.record.uuid[3] run function tpa:users/ui/copy/uuid/part_3
execute unless data storage tpa:tpa temp.users_edit.selected.record.uuid[0] run tellraw @s {storage: "tpa:tpa", nbt: "loaded_lang.users_copy_unavailable", interpret: true}
