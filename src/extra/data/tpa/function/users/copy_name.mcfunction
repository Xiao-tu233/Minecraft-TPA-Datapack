# Parent function: tpa:users/copy_name/slot_*

function tpa:users/page/get

# #users.page.offset = (#users.page.result) *5
scoreboard players operation #users.page.offset tpa.variables = #users.page.result tpa.variables
scoreboard players remove #users.page.offset tpa.variables 1
scoreboard players operation #users.page.offset tpa.variables *= #5 tpa.variables

scoreboard players operation #users.index tpa.variables = #users.copy_name.slot tpa.variables
scoreboard players add #users.index tpa.variables 1
scoreboard players operation #users.index tpa.variables += #users.page.offset tpa.variables

data remove storage tpa:tpa temp.users.mark.input
execute store result storage tpa:tpa temp.users.mark.input.uid int 1 run scoreboard players get #users.index tpa.variables
function tpa:users/mark

function tpa:load_lang

data remove storage tpa:tpa temp.output
data modify storage tpa:tpa temp.output.menu set value {type: "minecraft:multi_action", exit_action: {label: {translate: "gui.done"}, width: 200, action: {type: "show_dialog", dialog: "tpa:exit_dialog"}}, title: "", pause: false, after_action: "none", columns: 4, body: {type: "minecraft:plain_message", contents: []}, actions: []}

data modify storage tpa:tpa temp.output.menu.title set from storage tpa:tpa loaded_lang.users_copy_name_menu_title
data modify storage tpa:tpa temp.output.menu.chatbar_title set from storage tpa:tpa loaded_lang.users_chatbar_title
data modify storage tpa:tpa temp.output.menu.chatbar_title insert 1 from storage tpa:tpa temp.output.menu.title
# Draft text input frame for user to combine the UUID from the 4 integer values
data modify storage tpa:tpa temp.output.menu.actions set value [{action: {type: "copy_to_clipboard"}, slot_key: "name_copy"}]
data modify storage tpa:tpa temp.output.menu.actions[].width set value 100

data modify storage tpa:tpa temp.output.menu.body.contents append from storage tpa:tpa users[{marked:1b}].name
data modify storage tpa:tpa temp.output.menu.actions[0].action.value set string storage tpa:tpa users[{marked:1b}].name

data modify storage tpa:tpa temp.output.menu.actions[0].label set from storage tpa:tpa loaded_lang.users_copy_name_button
data modify storage tpa:tpa temp.output.menu.actions[0].tooltip set from storage tpa:tpa loaded_lang.users_copy_name_button_hoverevent
data modify storage tpa:tpa temp.output.menu.actions[0].brackets set from storage tpa:tpa temp.output_components.button_brackets.normal
data modify storage tpa:tpa temp.output.menu.actions[0].space set value " "

data modify storage tpa:tpa temp.output.menu.actions[].chatbar_clickevent set value {text: "", click_event: {action: "copy_to_clipboard"}}
data modify storage tpa:tpa temp.output.menu.actions[0].chatbar_clickevent.click_event.value set string storage tpa:tpa users[{marked:1b}].name

function tpa:output/menu