# Called by: (Player) Any OP, Quoted by: tpa:users/set_name (parsed operation in fact)

data modify storage tpa:tpa temp.users.input.uid set from storage tpa:tpa temp.operation.users.set_name.confirm
function tpa:users/get

scoreboard players operation #menu.uid tpa.variables = @s tpa.uid
function tpa:menu/mark

# Set the menu snapshot to the users set_name menu
execute unless data storage tpa:tpa menu[{marked:1b}] run function tpa:menu/create
data modify storage tpa:tpa menu[{marked:1b}].buttons set value [{input:1b, operation: {users: {set_name: 1b}}}, {operation: {users: {set_name: {apply: 1b}}}}, {operation: {users: {set_name: {abort: 1b}}}}]
data modify storage tpa:tpa menu[{marked:1b}].buttons[1].users.set_name.apply set from storage tpa:tpa temp.operation.users.set_name.confirm
data remove storage tpa:tpa menu[{marked:1b}].marked

# Set input listener to users set_name menu
execute store result storage tpa:tpa temp.input.editor int 1 run scoreboard players get @s tpa.uid

function tpa:load_lang


data remove storage tpa:tpa temp.output
data modify storage tpa:tpa temp.output.menu set value {type: "minecraft:multi_action", exit_action: {label: {translate: "gui.done"}, width: 200, action: {type: "show_dialog", dialog: "tpa:exit_dialog"}}, title: "", pause: false, after_action: "none", columns: 4, body: {type: "minecraft:plain_message", contents: []}, actions: []}

data modify storage tpa:tpa temp.output.menu.title set from storage tpa:tpa loaded_lang.users_set_name_menu_title
data modify storage tpa:tpa temp.output.menu.chatbar_title set from storage tpa:tpa loaded_lang.users_chatbar_title
data modify storage tpa:tpa temp.output.menu.chatbar_title insert 1 from storage tpa:tpa temp.output.menu.title
# Draft text input frame for user to combine the UUID from the 4 integer values
data modify storage tpa:tpa temp.output.menu.inputs set value [{key: "name", type: "text", label: 300, label: ""}]
data modify storage tpa:tpa temp.output.menu.actions set value [{action: {type: "run_command", command: "/function tpa:users/set_name/with_parsing"}}, {action: {type: "run_command", command: "/function tpa:users/set_name/apply"}}, {action: {type: "run_command", command: "/function tpa:users/set_name/abort"}}]
data modify storage tpa:tpa temp.output.menu.actions[].width set value 100

data modify storage tpa:tpa temp.output.menu.body.contents set from storage tpa:tpa loaded_lang.users_set_name_menu_body
data modify storage tpa:tpa temp.output.menu.chatbar_body.contents set from storage tpa:tpa loaded_lang.users_set_name_menu_chatbar_body

data modify storage tpa:tpa temp.output.menu.actions[0].label set from storage tpa:tpa loaded_lang.users_set_name_again_button
data modify storage tpa:tpa temp.output.menu.actions[0].tooltip set from storage tpa:tpa loaded_lang.users_set_name_again_button_hoverevent
data modify storage tpa:tpa temp.output.menu.actions[1].label set from storage tpa:tpa loaded_lang.input_button_apply
data modify storage tpa:tpa temp.output.menu.actions[1].tooltip set from storage tpa:tpa loaded_lang.users_button_apply_hoverevent
data modify storage tpa:tpa temp.output.menu.actions[2].label set from storage tpa:tpa loaded_lang.input_button_abort
data modify storage tpa:tpa temp.output.menu.actions[2].tooltip set from storage tpa:tpa loaded_lang.users_button_abort_hoverevent
data modify storage tpa:tpa temp.output.menu.actions[].brackets set from storage tpa:tpa temp.output_components.button_brackets.normal
data modify storage tpa:tpa temp.output.menu.actions[].space set value " "

data modify storage tpa:tpa temp.output.menu.actions[0].chatbar_clickevent set value {text: "", click_event: {action: "suggest_command", command: "/data modify storage tpa:tpa temp.input.value set value \"\""}}

function tpa:output/menu