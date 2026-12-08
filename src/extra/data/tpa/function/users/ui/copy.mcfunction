function tpa:load_lang
tellraw @s ["", {interpret: true, storage: "tpa:tpa", nbt: "loaded_lang.users_dialog_title", color: "aqua"}]
execute if data storage tpa:tpa temp.users_ui.edit{action:1} run function tpa:users/ui/copy/name
execute if data storage tpa:tpa temp.users_ui.edit{action:2} run function tpa:users/ui/copy/uuid
tellraw @s ["  ", {text: "[", color: "white", click_event: {action: "run_command", command: "/function tpa:users/edit/close"}, extra: [{interpret: true, storage: "tpa:tpa", nbt: "loaded_lang.users_edit_back", color: "gray"}, "]"]}]
function tpa:users/ui/copy_dialog
