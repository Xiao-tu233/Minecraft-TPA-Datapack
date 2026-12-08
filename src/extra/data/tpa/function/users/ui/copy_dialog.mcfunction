data remove storage tpa:tpa temp.dialog
data modify storage tpa:tpa temp.dialog set value {type: "minecraft:multi_action", pause: false, after_action: "none", columns: 2, body: {type: "minecraft:plain_message", contents: []}, inputs: [], actions: []}
data modify storage tpa:tpa temp.dialog.title set from storage tpa:tpa loaded_lang.users_dialog_title

execute if data storage tpa:tpa temp.users_ui.edit{action:1} if data storage tpa:tpa temp.users_edit.selected.record.name run data modify storage tpa:tpa temp.dialog.actions append value {action: {type: "minecraft:copy_to_clipboard", value: ""}, label: "", tooltip: ""}
execute if data storage tpa:tpa temp.users_ui.edit{action:1} if data storage tpa:tpa temp.users_edit.selected.record.name run data modify storage tpa:tpa temp.dialog.actions[-1].action.value set from storage tpa:tpa temp.users_edit.selected.record.name
execute if data storage tpa:tpa temp.users_ui.edit{action:1} if data storage tpa:tpa temp.users_edit.selected.record.name run data modify storage tpa:tpa temp.dialog.actions[-1].label set from storage tpa:tpa loaded_lang.users_copy_name
execute if data storage tpa:tpa temp.users_ui.edit{action:2} if data storage tpa:tpa temp.users_edit.selected.record.uuid[0] run function tpa:users/ui/copy_dialog/uuid

execute if data storage tpa:tpa temp.users_ui.edit{action:2} if data storage tpa:tpa temp.users_edit.selected.record.uuid[0] run data modify storage tpa:tpa temp.dialog.inputs append value {key: "combined", type: "text", width: 400, initial: "[I; , , , ]"}
execute if data storage tpa:tpa temp.users_ui.edit{action:2} if data storage tpa:tpa temp.users_edit.selected.record.uuid[0] run data modify storage tpa:tpa temp.dialog.inputs[-1].label set from storage tpa:tpa loaded_lang.users_edit_uuid_array_input
execute if data storage tpa:tpa temp.users_ui.edit{action:2} if data storage tpa:tpa temp.users_edit.selected.record.uuid[0] run data modify storage tpa:tpa temp.dialog.actions append value {action: {type: "minecraft:dynamic/run_command", template: "/function tpa:users/ui/copy_dialog/combined {value:\"$(combined)\"}"}, label: "", tooltip: ""}
execute if data storage tpa:tpa temp.users_ui.edit{action:2} if data storage tpa:tpa temp.users_edit.selected.record.uuid[0] run data modify storage tpa:tpa temp.dialog.actions[-1].label set from storage tpa:tpa loaded_lang.users_edit_stage
data modify storage tpa:tpa temp.dialog.actions append value {action: {type: "minecraft:run_command", command: "/function tpa:users/edit/close"}, label: "", tooltip: ""}
data modify storage tpa:tpa temp.dialog.actions[-1].label set from storage tpa:tpa loaded_lang.users_edit_back
data remove storage tpa:tpa temp.args
data modify storage tpa:tpa temp.args.dialog set from storage tpa:tpa temp.dialog
function tpa:util/dialog with storage tpa:tpa temp.args
