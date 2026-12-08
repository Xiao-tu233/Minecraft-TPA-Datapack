execute if data storage tpa:tpa temp.users_edit.selected.record.name run data modify storage tpa:tpa temp.users_copy.label set from storage tpa:tpa loaded_lang.users_copy_name
execute if data storage tpa:tpa temp.users_edit.selected.record.name run data modify storage tpa:tpa temp.users_copy.value set from storage tpa:tpa temp.users_edit.selected.record.name
execute if data storage tpa:tpa temp.users_edit.selected.record.name run data modify storage tpa:tpa temp.users_copy.hover set from storage tpa:tpa loaded_lang.users_menu_copy_name_hover
execute if data storage tpa:tpa temp.users_edit.selected.record.name run function tpa:users/ui/copy_component with storage tpa:tpa temp.users_copy
execute unless data storage tpa:tpa temp.users_edit.selected.record.name run tellraw @s {storage: "tpa:tpa", nbt: "loaded_lang.users_copy_unavailable", interpret: true}
