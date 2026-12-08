data modify storage tpa:tpa temp.users_edit.selected.uid set from storage tpa:tpa temp.users_edit.selected.record.uid
data modify storage tpa:tpa temp.users_edit.draft set from storage tpa:tpa temp.users_edit.destination.uid
data modify storage tpa:tpa temp.users_ui.edit.selected set from storage tpa:tpa temp.users_edit.selected
function tpa:users/edit/freeze
