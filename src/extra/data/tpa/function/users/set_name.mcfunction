# Parent function: tpa:users/set_name/slot_*

#! Should also be availble to be parsed with argument of uid

function tpa:users/page/get

# #users.page.offset = (#users.page.result) *5
scoreboard players operation #users.page.offset tpa.variables = #users.page.result tpa.variables
scoreboard players remove #users.page.offset tpa.variables 1
scoreboard players operation #users.page.offset tpa.variables *= #5 tpa.variables

scoreboard players operation #users.index tpa.variables = #users.set_name.slot tpa.variables
scoreboard players add #users.index tpa.variables 1
scoreboard players operation #users.index tpa.variables += #users.page.offset tpa.variables

execute store result storage tpa:tpa temp.users.input.uid int 1 run scoreboard players get #users.index tpa.variables
function tpa:users/get

scoreboard players operation #menu.uid tpa.variables = @s tpa.uid
function tpa:menu/mark

# Set the menu snapshot to the users set_name menu
execute unless data storage tpa:tpa menu[{marked:1b}] run function tpa:menu/create
data modify storage tpa:tpa menu[{marked:1b}].buttons set value [{input:1b, operation: {users: {set_name: {confirm: -1}}}}, {}, {operation: {users: {set_name: {abort: 1b}}}}]
execute store result storage tpa:tpa menu[{marked:1b}].buttons[0].users.set_name.confirm int 1 run scoreboard players get #users.index tpa.variables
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
data modify storage tpa:tpa temp.output.menu.actions set value [{action: {type: "dynamic/run_command", template: "/data modify storage tpa:tpa temp.input.value set value \"$(name)\""}, slot_key: "name_set"}, {slot_key: "name_apply"}, {action: {type: "run_command", command: "/function tpa:users/set_name/abort"}}]
data modify storage tpa:tpa temp.output.menu.actions[].width set value 100

data modify storage tpa:tpa temp.output.menu.body.contents set from storage tpa:tpa loaded_lang.users_set_name_menu_body
data modify storage tpa:tpa temp.output.menu.chatbar_body.contents set from storage tpa:tpa loaded_lang.users_set_name_menu_chatbar_body

data modify storage tpa:tpa temp.output.menu.actions[0].label set from storage tpa:tpa loaded_lang.users_set_name_button
data modify storage tpa:tpa temp.output.menu.actions[0].tooltip set from storage tpa:tpa loaded_lang.users_set_name_button_hoverevent
data modify storage tpa:tpa temp.output.menu.actions[1].label set from storage tpa:tpa loaded_lang.input_button_apply
data modify storage tpa:tpa temp.output.menu.actions[1].tooltip set from storage tpa:tpa loaded_lang.users_button_apply_hoverevent_notavail
data modify storage tpa:tpa temp.output.menu.actions[2].label set from storage tpa:tpa loaded_lang.input_button_abort
data modify storage tpa:tpa temp.output.menu.actions[2].tooltip set from storage tpa:tpa loaded_lang.users_button_abort_hoverevent
data modify storage tpa:tpa temp.output.menu.actions[].brackets set from storage tpa:tpa temp.output_components.button_brackets.normal
data modify storage tpa:tpa temp.output.menu.actions[1].brackets set from storage tpa:tpa temp.output_components.button_brackets.disabled
data modify storage tpa:tpa temp.output.menu.actions[].space set value " "

data modify storage tpa:tpa temp.output.menu.actions[0].chatbar_clickevent set value {text: "", click_event: {action: "suggest_command", command: "/data modify storage tpa:tpa temp.input.value set value \"\""}}

function tpa:output/menu