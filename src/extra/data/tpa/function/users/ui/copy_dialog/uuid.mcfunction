data modify storage tpa:tpa temp.dialog.actions append value {action: {type: "minecraft:copy_to_clipboard", value: ""}, label: "", tooltip: ""}
data modify storage tpa:tpa temp.dialog.actions[-1].action.value set string storage tpa:tpa temp.users_edit.selected.record.uuid[0]
data modify storage tpa:tpa temp.dialog.actions[-1].label set value "UUID[0]"
data modify storage tpa:tpa temp.dialog.actions append value {action: {type: "minecraft:copy_to_clipboard", value: ""}, label: "", tooltip: ""}
data modify storage tpa:tpa temp.dialog.actions[-1].action.value set string storage tpa:tpa temp.users_edit.selected.record.uuid[1]
data modify storage tpa:tpa temp.dialog.actions[-1].label set value "UUID[1]"
data modify storage tpa:tpa temp.dialog.actions append value {action: {type: "minecraft:copy_to_clipboard", value: ""}, label: "", tooltip: ""}
data modify storage tpa:tpa temp.dialog.actions[-1].action.value set string storage tpa:tpa temp.users_edit.selected.record.uuid[2]
data modify storage tpa:tpa temp.dialog.actions[-1].label set value "UUID[2]"
data modify storage tpa:tpa temp.dialog.actions append value {action: {type: "minecraft:copy_to_clipboard", value: ""}, label: "", tooltip: ""}
data modify storage tpa:tpa temp.dialog.actions[-1].action.value set string storage tpa:tpa temp.users_edit.selected.record.uuid[3]
data modify storage tpa:tpa temp.dialog.actions[-1].label set value "UUID[3]"
