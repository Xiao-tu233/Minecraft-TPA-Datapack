# Input: minecraft:dialog(Inline Dialog) temp.output.menu \
            str temp.output.menu.chatbar_title, \
            str temp.output.menu.actions[].space, str temp.output.menu.actions[].brackets, \
            str temp.output.menu.actions[].slot_key // Temporary key for locating action entries \

tellraw @s [{storage: "tpa:tpa", nbt: "temp.output.menu.charbar_title[0]"}, {storage: "tpa:tpa", nbt: "temp.output.menu.title"}, {storage: "tpa:tpa", nbt: "temp.output.menu.charbar_title[1]"}]
tellraw @s [{storage: "tpa:tpa", nbt: "temp.output.menu.body"}, "\n"]
tellraw @s [\
    {}\
]



tellraw @s ["", \
    {text: "", click_event: {type: "run_command", command: "/function tpa:users/pages/previous"}, extra: [{storage: "tpa:tpa", nbt: "temp.output.menu.actions[{action:{command:\"/function tpa:users/page/previous\"}}].brackets[0]"}, {storage: "tpa:tpa", nbt: "temp.output.menu.actions[{action:{command:\"/function tpa:users/page/previous\"}}].label"}, {storage: "tpa:tpa", nbt: "temp.output.menu.actions[{action:{command:\"/function tpa:users/page/previous\"}}].brackets[1]"}], hover_event: {action: "show_text", value: {storage: "tpa:tpa", nbt: "temp.output.menu.actions[{action:{command:\"/function tpa:users/page/previous\"}}].tooltip"}}}, \
    {text: "", extra: [{storage: "tpa:tpa", nbt: "temp.output.menu.actions[{slot_key:\"previous_page\"}].brackets[0]"}, {storage: "tpa:tpa", nbt: "temp.output.menu.actions[{slot_key:\"previous_page\"}].label"}, {storage: "tpa:tpa", nbt: "temp.output.menu.actions[{slot_key:\"previous_page\"}].brackets[1]"}], hover_event: {action: "show_text", value: {storage: "tpa:tpa", nbt: "temp.output.menu.actions[{slot_key:\"previous_page\"}].tooltip"}}}, \
    "                ", \
    {text: "", click_event: {type: "run_command", command: "/function tpa:users/pages/next"}, extra: [{storage: "tpa:tpa", nbt: "temp.output.menu.actions[{action:{command:\"/function tpa:users/page/next\"}}].brackets[0]"}, {storage: "tpa:tpa", nbt: "temp.output.menu.actions[{action:{command:\"/function tpa:users/page/next\"}}].label"}, {storage: "tpa:tpa", nbt: "temp.output.menu.actions[{action:{command:\"/function tpa:users/page/next\"}}].brackets[1]"}], hover_event: {action: "show_text", value: {storage: "tpa:tpa", nbt: "temp.output.menu.actions[{action:{command:\"/function tpa:users/page/next\"}}].tooltip"}}}, \
    {text: "", extra: [{storage: "tpa:tpa", nbt: "temp.output.menu.actions[{slot_key:\"next_page\"}].brackets[0]"}, {storage: "tpa:tpa", nbt: "temp.output.menu.actions[{slot_key:\"next_page\"}].label"}, {storage: "tpa:tpa", nbt: "temp.output.menu.actions[{slot_key:\"next_page\"}].brackets[1]"}], hover_event: {action: "show_text", value: {storage: "tpa:tpa", nbt: "temp.output.menu.actions[{slot_key:\"next_page\"}].tooltip"}}}, \
]



data remove storage tpa:tpa temp.args
data remove storage tpa:tpa temp.output.menu.actions[].space
data remove storage tpa:tpa temp.output.menu.actions[].brackets
data remove storage tpa:tpa temp.output.menu.actions[].chatbar_label
data remove storage tpa:tpa temp.output.menu.actions[].slot_key
data remove storage tpa:tpa temp.output.menu.chatbar_title
data modify storage tpa:tpa temp.args.dialog set from storage tpa:tpa temp.output.menu
function tpa:util/dialog with storage tpa:tpa temp.args
