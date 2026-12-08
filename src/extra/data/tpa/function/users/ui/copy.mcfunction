function tpa:users/ui/submenu
data modify storage tpa:tpa temp.output.menu.actions prepend value {label: "", action: {type: "minecraft:copy_to_clipboard", value: ""}}
execute if score #users.ui.action tpa.variables matches 1 run data modify storage tpa:tpa temp.output.menu.actions[0].label set from storage tpa:tpa loaded_lang.users_copy_name
execute if score #users.ui.action tpa.variables matches 1 run data modify storage tpa:tpa temp.output.menu.actions[0].action.value set from storage tpa:tpa temp.users_edit.selected.record.name
execute if score #users.ui.action tpa.variables matches 2 run data modify storage tpa:tpa temp.output.menu.actions[0].label set from storage tpa:tpa loaded_lang.users_button_copy_uuid
execute if score #users.ui.action tpa.variables matches 2 run data modify storage tpa:tpa temp.output.menu.actions[0].action.value set string storage tpa:tpa temp.users_edit.selected.record.uuid
execute if data storage tpa:tpa temp.output.menu.actions[0].action{value: ""} run data modify storage tpa:tpa temp.output.menu.actions[0].label set from storage tpa:tpa loaded_lang.users_copy_unavailable
execute if data storage tpa:tpa temp.output.menu.actions[0].action{value: ""} run data remove storage tpa:tpa temp.output.menu.actions[0].action
execute if score #users.ui.action tpa.variables matches 1 run data modify storage tpa:tpa temp.output.menu.actions[0].tooltip set from storage tpa:tpa loaded_lang.users_menu_copy_name_hover
execute if score #users.ui.action tpa.variables matches 2 run data modify storage tpa:tpa temp.output.menu.actions[0].tooltip set from storage tpa:tpa loaded_lang.users_button_copy_uuid_hoverevent
function tpa:output/menu
