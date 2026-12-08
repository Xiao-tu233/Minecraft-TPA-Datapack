function tpa:users/ui/submenu
data modify storage tpa:tpa temp.output.menu.body.contents append value {text:"\n"}
data modify storage tpa:tpa temp.output.menu.body.contents append from storage tpa:tpa loaded_lang.users_edit_preview
data modify storage tpa:tpa temp.output.menu.body.contents append value {storage:"tpa:tpa", nbt:"temp.users_edit.draft", interpret:false}
execute if data storage tpa:tpa temp.users_edit.destination.record unless data storage tpa:tpa temp.users_edit.destination.record{vacant:1b} run function tpa:users/edit/preview_swap
data modify storage tpa:tpa temp.output.menu.actions prepend value {label:"", action:{type:"minecraft:run_command", command:"/function tpa:users/edit/confirm"}}
data modify storage tpa:tpa temp.output.menu.actions[0].label set from storage tpa:tpa loaded_lang.users_edit_apply
execute if data storage tpa:tpa temp.users_edit.destination.record unless data storage tpa:tpa temp.users_edit.destination.record{vacant:1b} run data modify storage tpa:tpa temp.output.menu.actions[0].label set from storage tpa:tpa loaded_lang.users_edit_swap
function tpa:output/menu
