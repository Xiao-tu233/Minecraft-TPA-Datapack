# Parent function: tpa:users/copy_uuid/slot_*

function tpa:users/page/get

# #users.page.offset = (#users.page.result) *5
scoreboard players operation #users.page.offset tpa.variables = #users.page.result tpa.variables
scoreboard players operation #users.page.offset tpa.variables *= #5 tpa.variables

scoreboard players operation #users.index tpa.variables = #users.copy_uuid.slot tpa.variables
scoreboard players operation #users.index tpa.variables += #users.page.offset tpa.variables

execute store result storage tpa:tpa temp.users.input.uid int 1 run scoreboard players get #users.index tpa.variables
function tpa:users/get

function tpa:load_lang

data remove storage tpa:tpa temp.output
data modify storage tpa:tpa temp.output.menu set value {type: "minecraft:multi_action", exit_action: {label: {translate: "gui.done"}, width: 200}, title: "", pause: false, after_action: "close", columns: 4}

data modify storage tpa:tpa temp.output.menu.title set from storage tpa:tpa loaded_lang.users_copy_uuid_menu_title
data modify storage tpa:tpa temp.output.menu.inputs set value [{key: "draft", type: "text", initial: "[I; , , , ]"}]
data modify storage tpa:tpa temp.output.menu.actions set value []