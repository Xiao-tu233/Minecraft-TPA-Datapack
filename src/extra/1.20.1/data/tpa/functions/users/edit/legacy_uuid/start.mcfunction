function tpa:users/ui/read
data modify storage tpa:tpa temp.users_ui.edit.uuid_array set value [I; 0, 0, 0, 0]
data modify storage tpa:tpa temp.users_ui.edit.uuid_count set value 0
function tpa:users/ui/save
function tpa:users/edit/legacy_uuid/prompt
