function tpa:users/ui/submenu
data modify storage tpa:tpa temp.output.menu.inputs set value [{key:"edit", type:"text", label:"", width:280, max_length:120}]
data modify storage tpa:tpa temp.output.menu.actions prepend value {label:"", action:{type:"dynamic/run_command", template:"/data modify storage tpa:tpa temp.users_mailbox set value $(edit)"}}
data modify storage tpa:tpa temp.output.menu.actions[0].label set from storage tpa:tpa loaded_lang.users_edit_stage
execute if score #users.ui.action tpa.variables matches 3 run data modify storage tpa:tpa temp.output.menu.inputs[0].label set from storage tpa:tpa loaded_lang.users_edit_uuid_input
execute if score #users.ui.action tpa.variables matches 3 run data modify storage tpa:tpa temp.output.menu.actions[0].chat_command set value "/data modify storage tpa:tpa temp.users_mailbox set value [I; 0, 0, 0, 0]"
execute if score #users.ui.action tpa.variables matches 4 run data modify storage tpa:tpa temp.output.menu.inputs[0].label set from storage tpa:tpa loaded_lang.users_edit_uid_input
execute if score #users.ui.action tpa.variables matches 4 run data modify storage tpa:tpa temp.output.menu.actions[0].chat_command set value "/data modify storage tpa:tpa temp.users_mailbox set value "
execute if score #users.ui.action tpa.variables matches 6 run data modify storage tpa:tpa temp.output.menu.inputs[0].label set from storage tpa:tpa loaded_lang.users_edit_register_input
execute if score #users.ui.action tpa.variables matches 6 run data modify storage tpa:tpa temp.output.menu.actions[0].chat_command set value "/data modify storage tpa:tpa temp.users_mailbox set value {name:\"\"}"
data modify storage tpa:tpa temp.output.menu.actions[0].tooltip set from storage tpa:tpa temp.output.menu.inputs[0].label
data modify storage tpa:tpa temp.output.menu.body.contents append value {text:"\n"}
data modify storage tpa:tpa temp.output.menu.body.contents append from storage tpa:tpa temp.output.menu.inputs[0].label
execute if score #users.ui.action tpa.variables matches 4 run data modify storage tpa:tpa temp.output.menu.body.contents append value {text:"\\n"}
execute if score #users.ui.action tpa.variables matches 4 run data modify storage tpa:tpa temp.output.menu.body.contents append from storage tpa:tpa loaded_lang.users_edit_move_help
function tpa:output/menu
