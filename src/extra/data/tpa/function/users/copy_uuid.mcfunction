# Parent function: tpa:users/copy_uuid/slot_*

function tpa:users/page/get

# #users.page.offset = (#users.page.result) *5
scoreboard players operation #users.page.offset tpa.variables = #users.page.result tpa.variables
scoreboard players remove #users.page.offset tpa.variables 1
scoreboard players operation #users.page.offset tpa.variables *= #5 tpa.variables

scoreboard players operation #users.index tpa.variables = #users.copy_uuid.slot tpa.variables
scoreboard players add #users.index tpa.variables 1
scoreboard players operation #users.index tpa.variables += #users.page.offset tpa.variables

execute store result storage tpa:tpa temp.users.input.uid int 1 run scoreboard players get #users.index tpa.variables
function tpa:users/get

function tpa:load_lang

data remove storage tpa:tpa temp.output
data modify storage tpa:tpa temp.output.menu set value {type: "minecraft:multi_action", exit_action: {label: {translate: "gui.done"}, width: 200, action: {type: "show_dialog", dialog: "tpa:exit_dialog"}}, title: "", pause: false, after_action: "none", columns: 4, body: {type: "minecraft:plain_message", contents: []}, actions: []}

data modify storage tpa:tpa temp.output.menu.title set from storage tpa:tpa loaded_lang.users_copy_uuid_menu_title
data modify storage tpa:tpa temp.output.menu.chatbar_title set from storage tpa:tpa loaded_lang.users_chatbar_title
data modify storage tpa:tpa temp.output.menu.chatbar_title insert 1 from storage tpa:tpa temp.output.menu.title
# Draft text input frame for user to combine the UUID from the 4 integer values
data modify storage tpa:tpa temp.output.menu.inputs set value [{key: "draft", type: "text", initial: "[I; , , , ]", label: ""}]
# UUID format: [I; <msb_hi>, <msb_lo>, <lsb_hi>, <lsb_lo>]
# these keys are for Most Significant Bits (High and Low) and Least Significant Bits (High and Low)
data modify storage tpa:tpa temp.output.menu.actions set value [{action: {type: "copy_to_clipboard"}, slot_key: "uuid_copy_msbhi"}, {action: {type: "copy_to_clipboard"}, slot_key: "uuid_copy_msblo"}, {action: {type: "copy_to_clipboard"}, slot_key: "uuid_copy_lsbhi"}, {action: {type: "copy_to_clipboard"}, slot_key: "uuid_copy_lsblo"}]
data modify storage tpa:tpa temp.output.menu.actions[].width set value 100

data modify storage tpa:tpa temp.output.menu.body.contents set value ["[I;", ", ", ", ", ", ", "]"]
data modify storage tpa:tpa temp.output.menu.body.contents insert 1 string storage tpa:tpa temp.users.result.uuid[0]
data modify storage tpa:tpa temp.output.menu.body.contents insert 3 string storage tpa:tpa temp.users.result.uuid[1]
data modify storage tpa:tpa temp.output.menu.body.contents insert 5 string storage tpa:tpa temp.users.result.uuid[2]
data modify storage tpa:tpa temp.output.menu.body.contents insert 7 string storage tpa:tpa temp.users.result.uuid[3]

data modify storage tpa:tpa temp.output.menu.actions[0].action.value set string storage tpa:tpa temp.users.result.uuid[0]
data modify storage tpa:tpa temp.output.menu.actions[1].action.value set string storage tpa:tpa temp.users.result.uuid[1]
data modify storage tpa:tpa temp.output.menu.actions[2].action.value set string storage tpa:tpa temp.users.result.uuid[2]
data modify storage tpa:tpa temp.output.menu.actions[3].action.value set string storage tpa:tpa temp.users.result.uuid[3]

data modify storage tpa:tpa temp.output.menu.actions[0].label set from storage tpa:tpa loaded_lang.users_copy_uuid_button_msbhi
data modify storage tpa:tpa temp.output.menu.actions[1].label set from storage tpa:tpa loaded_lang.users_copy_uuid_button_msblo
data modify storage tpa:tpa temp.output.menu.actions[2].label set from storage tpa:tpa loaded_lang.users_copy_uuid_button_lsbhi
data modify storage tpa:tpa temp.output.menu.actions[3].label set from storage tpa:tpa loaded_lang.users_copy_uuid_button_lsblo
data modify storage tpa:tpa temp.output.menu.actions[0].tooltip set from storage tpa:tpa loaded_lang.users_copy_uuid_button_msbhi_hoverevent
data modify storage tpa:tpa temp.output.menu.actions[1].tooltip set from storage tpa:tpa loaded_lang.users_copy_uuid_button_msblo_hoverevent
data modify storage tpa:tpa temp.output.menu.actions[2].tooltip set from storage tpa:tpa loaded_lang.users_copy_uuid_button_lsbhi_hoverevent
data modify storage tpa:tpa temp.output.menu.actions[3].tooltip set from storage tpa:tpa loaded_lang.users_copy_uuid_button_lsblo_hoverevent
data modify storage tpa:tpa temp.output.menu.actions[0].brackets set from storage tpa:tpa temp.output_components.button_brackets.normal
data modify storage tpa:tpa temp.output.menu.actions[1].brackets set from storage tpa:tpa temp.output_components.button_brackets.normal
data modify storage tpa:tpa temp.output.menu.actions[2].brackets set from storage tpa:tpa temp.output_components.button_brackets.normal
data modify storage tpa:tpa temp.output.menu.actions[3].brackets set from storage tpa:tpa temp.output_components.button_brackets.normal
data modify storage tpa:tpa temp.output.menu.actions[].space set value " "

data modify storage tpa:tpa temp.output.menu.actions[].chatbar_clickevent set value {text: "", click_event: {action: "copy_to_clipboard"}}
data modify storage tpa:tpa temp.output.menu.actions[0].chatbar_clickevent.click_event.value set string storage tpa:tpa temp.users.result.uuid[0]
data modify storage tpa:tpa temp.output.menu.actions[1].chatbar_clickevent.click_event.value set string storage tpa:tpa temp.users.result.uuid[1]
data modify storage tpa:tpa temp.output.menu.actions[2].chatbar_clickevent.click_event.value set string storage tpa:tpa temp.users.result.uuid[2]
data modify storage tpa:tpa temp.output.menu.actions[3].chatbar_clickevent.click_event.value set string storage tpa:tpa temp.users.result.uuid[3]

function tpa:output/menu