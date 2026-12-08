execute if data storage tpa:tpa temp.users_ui.edit{action:3} run data modify storage tpa:tpa temp.dialog.inputs append value {key: "uuid_text", type: "minecraft:text", width: 400}
execute if data storage tpa:tpa temp.users_ui.edit{action:3} run data modify storage tpa:tpa temp.dialog.inputs[-1].label set from storage tpa:tpa loaded_lang.users_edit_uuid_string_input
execute if data storage tpa:tpa temp.users_ui.edit{action:3} run data modify storage tpa:tpa temp.dialog.actions append value {action: {type: "minecraft:dynamic/run_command", template: "/data modify storage tpa:tpa temp.users_mailbox set value uuid(\"$(uuid_text)\")"}, label: "", tooltip: ""}
execute if data storage tpa:tpa temp.users_ui.edit{action:3} run data modify storage tpa:tpa temp.dialog.actions[-1].label set from storage tpa:tpa loaded_lang.users_edit_stage
execute if data storage tpa:tpa temp.users_ui.edit{action:3} run data modify storage tpa:tpa temp.dialog.actions append value {action: {type: "minecraft:run_command", command: "/function tpa:users/edit/receive"}, label: "", tooltip: ""}
execute if data storage tpa:tpa temp.users_ui.edit{action:3} run data modify storage tpa:tpa temp.dialog.actions[-1].label set from storage tpa:tpa loaded_lang.users_edit_apply_uuid_string

execute if data storage tpa:tpa temp.users_ui.edit{action:6} run data modify storage tpa:tpa temp.dialog.inputs append value {key: "uuid_text", type: "minecraft:text", width: 400}
execute if data storage tpa:tpa temp.users_ui.edit{action:6} run data modify storage tpa:tpa temp.dialog.inputs[-1].label set from storage tpa:tpa loaded_lang.users_edit_uuid_string_input
execute if data storage tpa:tpa temp.users_ui.edit{action:6} run data modify storage tpa:tpa temp.dialog.actions append value {action: {type: "minecraft:dynamic/run_command", template: "/data modify storage tpa:tpa temp.users_mailbox set value {uuid:uuid(\"$(uuid_text)\")}"}, label: "", tooltip: ""}
execute if data storage tpa:tpa temp.users_ui.edit{action:6} run data modify storage tpa:tpa temp.dialog.actions[-1].label set from storage tpa:tpa loaded_lang.users_edit_stage
execute if data storage tpa:tpa temp.users_ui.edit{action:6} run data modify storage tpa:tpa temp.dialog.actions append value {action: {type: "minecraft:run_command", command: "/function tpa:users/edit/receive"}, label: "", tooltip: ""}
execute if data storage tpa:tpa temp.users_ui.edit{action:6} run data modify storage tpa:tpa temp.dialog.actions[-1].label set from storage tpa:tpa loaded_lang.users_edit_apply_uuid_string
