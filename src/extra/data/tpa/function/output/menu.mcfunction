# Input: minecraft:dialog(Inline Dialog) temp.output.menu \
            str temp.output.menu.chatbar_title, \
            str temp.output.menu.actions[].space, str temp.output.menu.actions[].brackets, \
            str temp.output.menu.actions[].slot_key // Temporary key for locating action entries \


execute if score #debug_mode tpa.config matches 1 run tellraw @a [{translate: "[§bTPA§r] §6Debug§r: Chatbar menu rendered with %s ", with: [{storage: "tpa:tpa", nbt: "temp.output.menu"}]}]

execute store result score #output.lines tpa.variables run data get storage tpa:tpa temp.output.menu.actions
scoreboard players remove #output.lines tpa.variables 1
execute store result score #output.columns tpa.variables run data get storage tpa:tpa temp.output.menu.columns
scoreboard players operation #output.lines tpa.variables /= #output.columns tpa.variables
scoreboard players add #output.lines tpa.variables 1

execute if data storage tpa:tpa temp.output.menu.chatbar_title run tellraw @s [{interpret: true, storage: "tpa:tpa", nbt: "temp.output.menu.chatbar_title"}]
execute if data storage tpa:tpa temp.output.menu.chatbar_body run tellraw @s [{interpret: true, storage: "tpa:tpa", nbt: "temp.output.menu.chatbar_body.contents"}, "\n"]
execute unless data storage tpa:tpa temp.output.menu.chatbar_body if data storage tpa:tpa temp.output.menu.body run tellraw @s [{interpret: true, storage: "tpa:tpa", nbt: "temp.output.menu.body.contents"}, "\n"]
execute if score #output.lines tpa.variables matches 1.. run function tpa:output/menu/line_1
execute if score #output.lines tpa.variables matches 2.. run function tpa:output/menu/line_2
execute if score #output.lines tpa.variables matches 3.. run function tpa:output/menu/line_3
execute if score #output.lines tpa.variables matches 4.. run function tpa:output/menu/line_4
execute if score #output.lines tpa.variables matches 5.. run function tpa:output/menu/line_5

scoreboard players set #output.pagination_controls tpa.variables 0
execute if data storage tpa:tpa temp.output.menu.actions[{slot_key:"previous_page"}] run scoreboard players add #output.pagination_controls tpa.variables 1
execute if data storage tpa:tpa temp.output.menu.actions[{slot_key:"next_page"}] run scoreboard players add #output.pagination_controls tpa.variables 1
execute if data storage tpa:tpa temp.output.menu.actions[{action:{command:"/function tpa:users/page/previous"}}] run scoreboard players add #output.pagination_controls tpa.variables 1
execute if data storage tpa:tpa temp.output.menu.actions[{action:{command:"/function tpa:users/page/next"}}] run scoreboard players add #output.pagination_controls tpa.variables 1
execute if score #output.pagination_controls tpa.variables matches 2.. run tellraw @s ["", \
    {text: "", click_event: {action: "run_command", command: "/function tpa:users/page/previous"}, extra: [{interpret: true, storage: "tpa:tpa", nbt: "temp.output.menu.actions[{action:{command:\"/function tpa:users/page/previous\"}}].brackets[0]"}, {interpret: true, storage: "tpa:tpa", nbt: "temp.output.menu.actions[{action:{command:\"/function tpa:users/page/previous\"}}].label"}, {interpret: true, storage: "tpa:tpa", nbt: "temp.output.menu.actions[{action:{command:\"/function tpa:users/page/previous\"}}].brackets[1]"}], hover_event: {action: "show_text", value: {interpret: true, storage: "tpa:tpa", nbt: "temp.output.menu.actions[{action:{command:\"/function tpa:users/page/previous\"}}].tooltip"}}}, \
    {text: "", extra: [{interpret: true, storage: "tpa:tpa", nbt: "temp.output.menu.actions[{slot_key:\"previous_page\"}].brackets[0]"}, {interpret: true, storage: "tpa:tpa", nbt: "temp.output.menu.actions[{slot_key:\"previous_page\"}].label"}, {interpret: true, storage: "tpa:tpa", nbt: "temp.output.menu.actions[{slot_key:\"previous_page\"}].brackets[1]"}], hover_event: {action: "show_text", value: {interpret: true, storage: "tpa:tpa", nbt: "temp.output.menu.actions[{slot_key:\"previous_page\"}].tooltip"}}}, \
    "                ", \
    {text: "", click_event: {action: "run_command", command: "/function tpa:users/page/next"}, extra: [{interpret: true, storage: "tpa:tpa", nbt: "temp.output.menu.actions[{action:{command:\"/function tpa:users/page/next\"}}].brackets[0]"}, {interpret: true, storage: "tpa:tpa", nbt: "temp.output.menu.actions[{action:{command:\"/function tpa:users/page/next\"}}].label"}, {interpret: true, storage: "tpa:tpa", nbt: "temp.output.menu.actions[{action:{command:\"/function tpa:users/page/next\"}}].brackets[1]"}], hover_event: {action: "show_text", value: {interpret: true, storage: "tpa:tpa", nbt: "temp.output.menu.actions[{action:{command:\"/function tpa:users/page/next\"}}].tooltip"}}}, \
    {text: "", extra: [{interpret: true, storage: "tpa:tpa", nbt: "temp.output.menu.actions[{slot_key:\"next_page\"}].brackets[0]"}, {interpret: true, storage: "tpa:tpa", nbt: "temp.output.menu.actions[{slot_key:\"next_page\"}].label"}, {interpret: true, storage: "tpa:tpa", nbt: "temp.output.menu.actions[{slot_key:\"next_page\"}].brackets[1]"}], hover_event: {action: "show_text", value: {interpret: true, storage: "tpa:tpa", nbt: "temp.output.menu.actions[{slot_key:\"next_page\"}].tooltip"}}}, \
]

data remove storage tpa:tpa temp.args
data remove storage tpa:tpa temp.output.menu.actions[].space
data remove storage tpa:tpa temp.output.menu.actions[].brackets
data remove storage tpa:tpa temp.output.menu.actions[].chatbar_label
data remove storage tpa:tpa temp.output.menu.actions[].slot_key
data remove storage tpa:tpa temp.output.menu.actions[].chatbar_clickevent
data remove storage tpa:tpa temp.output.menu.chatbar_body
data remove storage tpa:tpa temp.output.menu.chatbar_title
data modify storage tpa:tpa temp.args.dialog set from storage tpa:tpa temp.output.menu
function tpa:util/dialog with storage tpa:tpa temp.args
