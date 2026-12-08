data modify storage tpa:tpa temp.users_copy set value {label: "UUID[2]: ", hover: "Copy this UUID integer"}
data modify storage tpa:tpa temp.users_copy.value set string storage tpa:tpa temp.users_edit.selected.record.uuid[2]
function tpa:users/ui/copy_component with storage tpa:tpa temp.users_copy
