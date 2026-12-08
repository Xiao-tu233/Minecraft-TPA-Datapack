function tpa:load_lang
data remove storage tpa:tpa temp.dialog
data modify storage tpa:tpa temp.dialog set value {type: "minecraft:multi_action", pause: false, after_action: "none", columns: 2, body: {type: "minecraft:plain_message", contents: []}, actions: []}
data modify storage tpa:tpa temp.dialog.title set from storage tpa:tpa loaded_lang.users_dialog_title
data modify storage tpa:tpa temp.dialog.body.contents append from storage tpa:tpa loaded_lang.users_edit_pick

execute if data storage tpa:tpa temp.users_picker.page[0] run data modify storage tpa:tpa temp.dialog.actions append value {action: {type: "minecraft:run_command", command: "/function tpa:users/select_existed/choose_0"}, label: [], tooltip: ""}
execute if data storage tpa:tpa temp.users_picker.page[0] run data modify storage tpa:tpa temp.dialog.actions[-1].label append from storage tpa:tpa temp.users_picker.page[0].name
execute if data storage tpa:tpa temp.users_picker.page[0] run data modify storage tpa:tpa temp.dialog.actions[-1].label append value " #"
execute if data storage tpa:tpa temp.users_picker.page[0] run data modify storage tpa:tpa temp.dialog.actions[-1].label append from storage tpa:tpa temp.users_picker.page[0].uid
execute if data storage tpa:tpa temp.users_picker.page[1] run data modify storage tpa:tpa temp.dialog.actions append value {action: {type: "minecraft:run_command", command: "/function tpa:users/select_existed/choose_1"}, label: [], tooltip: ""}
execute if data storage tpa:tpa temp.users_picker.page[1] run data modify storage tpa:tpa temp.dialog.actions[-1].label append from storage tpa:tpa temp.users_picker.page[1].name
execute if data storage tpa:tpa temp.users_picker.page[1] run data modify storage tpa:tpa temp.dialog.actions[-1].label append value " #"
execute if data storage tpa:tpa temp.users_picker.page[1] run data modify storage tpa:tpa temp.dialog.actions[-1].label append from storage tpa:tpa temp.users_picker.page[1].uid
execute if data storage tpa:tpa temp.users_picker.page[2] run data modify storage tpa:tpa temp.dialog.actions append value {action: {type: "minecraft:run_command", command: "/function tpa:users/select_existed/choose_2"}, label: [], tooltip: ""}
execute if data storage tpa:tpa temp.users_picker.page[2] run data modify storage tpa:tpa temp.dialog.actions[-1].label append from storage tpa:tpa temp.users_picker.page[2].name
execute if data storage tpa:tpa temp.users_picker.page[2] run data modify storage tpa:tpa temp.dialog.actions[-1].label append value " #"
execute if data storage tpa:tpa temp.users_picker.page[2] run data modify storage tpa:tpa temp.dialog.actions[-1].label append from storage tpa:tpa temp.users_picker.page[2].uid
execute if data storage tpa:tpa temp.users_picker.page[3] run data modify storage tpa:tpa temp.dialog.actions append value {action: {type: "minecraft:run_command", command: "/function tpa:users/select_existed/choose_3"}, label: [], tooltip: ""}
execute if data storage tpa:tpa temp.users_picker.page[3] run data modify storage tpa:tpa temp.dialog.actions[-1].label append from storage tpa:tpa temp.users_picker.page[3].name
execute if data storage tpa:tpa temp.users_picker.page[3] run data modify storage tpa:tpa temp.dialog.actions[-1].label append value " #"
execute if data storage tpa:tpa temp.users_picker.page[3] run data modify storage tpa:tpa temp.dialog.actions[-1].label append from storage tpa:tpa temp.users_picker.page[3].uid
execute if data storage tpa:tpa temp.users_picker.page[4] run data modify storage tpa:tpa temp.dialog.actions append value {action: {type: "minecraft:run_command", command: "/function tpa:users/select_existed/choose_4"}, label: [], tooltip: ""}
execute if data storage tpa:tpa temp.users_picker.page[4] run data modify storage tpa:tpa temp.dialog.actions[-1].label append from storage tpa:tpa temp.users_picker.page[4].name
execute if data storage tpa:tpa temp.users_picker.page[4] run data modify storage tpa:tpa temp.dialog.actions[-1].label append value " #"
execute if data storage tpa:tpa temp.users_picker.page[4] run data modify storage tpa:tpa temp.dialog.actions[-1].label append from storage tpa:tpa temp.users_picker.page[4].uid
execute unless data storage tpa:tpa temp.users_picker.page[0] run data modify storage tpa:tpa temp.dialog.body.contents append from storage tpa:tpa loaded_lang.users_edit_pick_none

execute if score #users.picker.page tpa.variables matches 2.. run data modify storage tpa:tpa temp.dialog.actions append value {action: {type: "minecraft:run_command", command: "/function tpa:users/select_existed/previous"}, label: "", tooltip: ""}
execute if score #users.picker.page tpa.variables matches 2.. run data modify storage tpa:tpa temp.dialog.actions[-1].label set from storage tpa:tpa loaded_lang.users_selector_button_previous_page
execute if data storage tpa:tpa temp.users_picker.remaining[0] run data modify storage tpa:tpa temp.dialog.actions append value {action: {type: "minecraft:run_command", command: "/function tpa:users/select_existed/next"}, label: "", tooltip: ""}
execute if data storage tpa:tpa temp.users_picker.remaining[0] run data modify storage tpa:tpa temp.dialog.actions[-1].label set from storage tpa:tpa loaded_lang.users_selector_button_next_page
data modify storage tpa:tpa temp.dialog.actions append value {action: {type: "minecraft:run_command", command: "/function tpa:users/edit/cancel"}, label: "", tooltip: ""}
data modify storage tpa:tpa temp.dialog.actions[-1].label set from storage tpa:tpa loaded_lang.users_edit_back

data remove storage tpa:tpa temp.args
data modify storage tpa:tpa temp.args.dialog set from storage tpa:tpa temp.dialog
function tpa:util/dialog with storage tpa:tpa temp.args
