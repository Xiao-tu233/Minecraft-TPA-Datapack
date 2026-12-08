# Shared users submenu shell. The final button always returns to the UID list.
data remove storage tpa:tpa temp.output
data modify storage tpa:tpa temp.output.menu set value {type: "minecraft:multi_action", pause: false, after_action: "none", columns: 2, layout: "actions", body: {type: "minecraft:plain_message", contents: [{text:""}, {text:" #"}, {text:""}]}, actions: [{label: "", action: {type: "minecraft:run_command", command: "/function tpa:users/edit/cancel"}}]}
data modify storage tpa:tpa temp.output.menu.title set from storage tpa:tpa loaded_lang.users_dialog_title
data modify storage tpa:tpa temp.output.menu.body.contents[0].text set from storage tpa:tpa loaded_lang.users_copy_slot
data modify storage tpa:tpa temp.output.menu.body.contents[2].text set string storage tpa:tpa temp.users_edit.selected.uid
execute if data storage tpa:tpa temp.users_edit.selected.record.name run data modify storage tpa:tpa temp.output.menu.body.contents append value {text:" · "}
execute if data storage tpa:tpa temp.users_edit.selected.record.name run data modify storage tpa:tpa temp.output.menu.body.contents append from storage tpa:tpa temp.users_edit.selected.record.name
data modify storage tpa:tpa temp.output.menu.actions[0].label set from storage tpa:tpa loaded_lang.users_edit_back
data modify storage tpa:tpa temp.output.menu.chatbar_title set from storage tpa:tpa temp.output.menu.title
