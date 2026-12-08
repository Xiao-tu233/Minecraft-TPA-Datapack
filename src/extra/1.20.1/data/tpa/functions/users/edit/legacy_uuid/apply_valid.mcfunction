execute if data storage tpa:tpa temp.users_ui.edit{action:3} run data modify storage tpa:tpa temp.users_mailbox set from storage tpa:tpa temp.users_ui.edit.uuid_array
execute if data storage tpa:tpa temp.users_ui.edit{action:6} run data modify storage tpa:tpa temp.users_mailbox set value {uuid: [I; 0, 0, 0, 0]}
execute if data storage tpa:tpa temp.users_ui.edit{action:6} run data modify storage tpa:tpa temp.users_mailbox.uuid set from storage tpa:tpa temp.users_ui.edit.uuid_array
function tpa:users/edit/receive
