function tpa:load_lang
data remove storage tpa:tpa temp.dialog
data modify storage tpa:tpa temp.dialog set value {type: "minecraft:multi_action", pause: false, after_action: "none", columns: 3, body: {type: "minecraft:plain_message", contents: []}, inputs: [], actions: []}
data modify storage tpa:tpa temp.dialog.title set from storage tpa:tpa loaded_lang.users_dialog_title

execute if data storage tpa:tpa temp.users_ui.edit{action:3} run data modify storage tpa:tpa temp.dialog.inputs append value {key: "uuid_array", type: "minecraft:text", width: 400}
execute if data storage tpa:tpa temp.users_ui.edit{action:3} run data modify storage tpa:tpa temp.dialog.inputs[-1].label set from storage tpa:tpa loaded_lang.users_edit_uuid_array_input
execute if data storage tpa:tpa temp.users_ui.edit{action:4} run data modify storage tpa:tpa temp.dialog.inputs append value {key: "uid", type: "minecraft:text", width: 280}
execute if data storage tpa:tpa temp.users_ui.edit{action:4} run data modify storage tpa:tpa temp.dialog.inputs[-1].label set from storage tpa:tpa loaded_lang.users_edit_uid_input
execute if data storage tpa:tpa temp.users_ui.edit{action:6} run data modify storage tpa:tpa temp.dialog.inputs append value {key: "uuid_array", type: "minecraft:text", width: 400}
execute if data storage tpa:tpa temp.users_ui.edit{action:6} run data modify storage tpa:tpa temp.dialog.inputs[-1].label set from storage tpa:tpa loaded_lang.users_edit_uuid_array_input
execute if data storage tpa:tpa temp.users_ui.edit{action:6} run data modify storage tpa:tpa temp.dialog.inputs append value {key: "name", type: "minecraft:text", width: 280}
execute if data storage tpa:tpa temp.users_ui.edit{action:6} run data modify storage tpa:tpa temp.dialog.inputs[-1].label set from storage tpa:tpa loaded_lang.users_edit_name_input

# Native integer-array applications.
execute if data storage tpa:tpa temp.users_ui.edit{action:3} run data modify storage tpa:tpa temp.dialog.actions append value {action: {type: "minecraft:dynamic/run_command", template: "/data modify storage tpa:tpa temp.users_mailbox set value $(uuid_array)"}, label: "", tooltip: ""}
execute if data storage tpa:tpa temp.users_ui.edit{action:3} run data modify storage tpa:tpa temp.dialog.actions[-1].label set from storage tpa:tpa loaded_lang.users_edit_stage
execute if data storage tpa:tpa temp.users_ui.edit{action:3} run data modify storage tpa:tpa temp.dialog.actions append value {action: {type: "minecraft:run_command", command: "/function tpa:users/edit/receive"}, label: "", tooltip: ""}
execute if data storage tpa:tpa temp.users_ui.edit{action:3} run data modify storage tpa:tpa temp.dialog.actions[-1].label set from storage tpa:tpa loaded_lang.users_edit_apply_uuid_array

# UID application.
execute if data storage tpa:tpa temp.users_ui.edit{action:4} run data modify storage tpa:tpa temp.dialog.actions append value {action: {type: "minecraft:dynamic/run_command", template: "/data modify storage tpa:tpa temp.users_mailbox set value $(uid)"}, label: "", tooltip: ""}
execute if data storage tpa:tpa temp.users_ui.edit{action:4} run data modify storage tpa:tpa temp.dialog.actions[-1].label set from storage tpa:tpa loaded_lang.users_edit_stage
execute if data storage tpa:tpa temp.users_ui.edit{action:4} run data modify storage tpa:tpa temp.dialog.actions append value {action: {type: "minecraft:run_command", command: "/function tpa:users/edit/receive"}, label: "", tooltip: ""}
execute if data storage tpa:tpa temp.users_ui.edit{action:4} run data modify storage tpa:tpa temp.dialog.actions[-1].label set from storage tpa:tpa loaded_lang.users_edit_apply

# Registration applications: array and name are intentionally independent.
execute if data storage tpa:tpa temp.users_ui.edit{action:6} run data modify storage tpa:tpa temp.dialog.actions append value {action: {type: "minecraft:dynamic/run_command", template: "/data modify storage tpa:tpa temp.users_mailbox set value {uuid:$(uuid_array)}"}, label: "", tooltip: ""}
execute if data storage tpa:tpa temp.users_ui.edit{action:6} run data modify storage tpa:tpa temp.dialog.actions[-1].label set from storage tpa:tpa loaded_lang.users_edit_stage
execute if data storage tpa:tpa temp.users_ui.edit{action:6} run data modify storage tpa:tpa temp.dialog.actions append value {action: {type: "minecraft:run_command", command: "/function tpa:users/edit/receive"}, label: "", tooltip: ""}
execute if data storage tpa:tpa temp.users_ui.edit{action:6} run data modify storage tpa:tpa temp.dialog.actions[-1].label set from storage tpa:tpa loaded_lang.users_edit_apply_uuid_array
execute if data storage tpa:tpa temp.users_ui.edit{action:6} run data modify storage tpa:tpa temp.dialog.actions append value {action: {type: "minecraft:dynamic/run_command", template: "/data modify storage tpa:tpa temp.users_mailbox set value {name:\"$(name)\"}"}, label: "", tooltip: ""}
execute if data storage tpa:tpa temp.users_ui.edit{action:6} run data modify storage tpa:tpa temp.dialog.actions[-1].label set from storage tpa:tpa loaded_lang.users_edit_stage
execute if data storage tpa:tpa temp.users_ui.edit{action:6} run data modify storage tpa:tpa temp.dialog.actions append value {action: {type: "minecraft:run_command", command: "/function tpa:users/edit/receive"}, label: "", tooltip: ""}
execute if data storage tpa:tpa temp.users_ui.edit{action:6} run data modify storage tpa:tpa temp.dialog.actions[-1].label set from storage tpa:tpa loaded_lang.users_edit_apply_name

function tpa:users/edit/input/uuid_string_dialog

data modify storage tpa:tpa temp.dialog.actions append value {action: {type: "minecraft:run_command", command: "/function tpa:users/edit/close"}, label: "", tooltip: ""}
data modify storage tpa:tpa temp.dialog.actions[-1].label set from storage tpa:tpa loaded_lang.users_edit_back
data remove storage tpa:tpa temp.args
data modify storage tpa:tpa temp.args.dialog set from storage tpa:tpa temp.dialog
function tpa:util/dialog with storage tpa:tpa temp.args
