# Macro input: {value: string}
$data modify storage tpa:tpa temp.users_copy_combined set value "$(value)"
data remove storage tpa:tpa temp.dialog
data modify storage tpa:tpa temp.dialog set value {type: "minecraft:multi_action", pause: false, after_action: "none", columns: 2, body: {type: "minecraft:plain_message", contents: []}, actions: [{action: {type: "minecraft:copy_to_clipboard", value: ""}, label: ""}, {action: {type: "minecraft:run_command", command: "/function tpa:users/edit/close"}, label: ""}]}
data modify storage tpa:tpa temp.dialog.title set from storage tpa:tpa loaded_lang.users_dialog_title
data modify storage tpa:tpa temp.dialog.body.contents append from storage tpa:tpa temp.users_copy_combined
data modify storage tpa:tpa temp.dialog.actions[0].action.value set from storage tpa:tpa temp.users_copy_combined
data modify storage tpa:tpa temp.dialog.actions[0].label set from storage tpa:tpa loaded_lang.users_button_copy_uuid
data modify storage tpa:tpa temp.dialog.actions[1].label set from storage tpa:tpa loaded_lang.users_edit_back
data remove storage tpa:tpa temp.args
data modify storage tpa:tpa temp.args.dialog set from storage tpa:tpa temp.dialog
function tpa:util/dialog with storage tpa:tpa temp.args
