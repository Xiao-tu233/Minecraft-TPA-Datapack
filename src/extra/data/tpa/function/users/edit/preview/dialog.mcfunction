function tpa:load_lang
data remove storage tpa:tpa temp.dialog
data modify storage tpa:tpa temp.dialog set value {type: "minecraft:multi_action", pause: false, after_action: "none", columns: 2, body: {type: "minecraft:plain_message", contents: []}, actions: []}
data modify storage tpa:tpa temp.dialog.title set from storage tpa:tpa loaded_lang.users_dialog_title
data modify storage tpa:tpa temp.dialog.body.contents append from storage tpa:tpa loaded_lang.users_edit_preview
data modify storage tpa:tpa temp.dialog.body.contents append value {storage: "tpa:tpa", nbt: "temp.users_edit.draft", interpret: false}
execute if data storage tpa:tpa temp.users_edit.destination.record unless data storage tpa:tpa temp.users_edit.destination.record{vacant:1b} run data modify storage tpa:tpa temp.dialog.body.contents append from storage tpa:tpa loaded_lang.users_edit_swap_prompt
data modify storage tpa:tpa temp.dialog.actions append value {action: {type: "minecraft:run_command", command: "/function tpa:users/edit/confirm"}, label: "", tooltip: ""}
data modify storage tpa:tpa temp.dialog.actions[-1].label set from storage tpa:tpa loaded_lang.users_edit_apply
execute if data storage tpa:tpa temp.users_edit.destination.record unless data storage tpa:tpa temp.users_edit.destination.record{vacant:1b} run data modify storage tpa:tpa temp.dialog.actions[-1].label set from storage tpa:tpa loaded_lang.users_edit_swap
data modify storage tpa:tpa temp.dialog.actions append value {action: {type: "minecraft:run_command", command: "/function tpa:users/edit/cancel"}, label: "", tooltip: ""}
data modify storage tpa:tpa temp.dialog.actions[-1].label set from storage tpa:tpa loaded_lang.users_edit_back
data remove storage tpa:tpa temp.args
data modify storage tpa:tpa temp.args.dialog set from storage tpa:tpa temp.dialog
function tpa:util/dialog with storage tpa:tpa temp.args
