data modify storage tpa:tpa temp.output.menu_chat append value {text:"[", extra:[{text:""},"] "], color:"gold"}
data modify storage tpa:tpa temp.output.menu_chat[-1].extra[0] set from storage tpa:tpa temp.output.menu_remaining[0].label
execute if data storage tpa:tpa temp.output.menu_remaining[0].tooltip run data modify storage tpa:tpa temp.output.menu_chat[-1].hover_event set value {action:"show_text", value:""}
execute if data storage tpa:tpa temp.output.menu_remaining[0].tooltip run data modify storage tpa:tpa temp.output.menu_chat[-1].hover_event.value set from storage tpa:tpa temp.output.menu_remaining[0].tooltip
execute if data storage tpa:tpa temp.output.menu_remaining[0].action{type:"minecraft:run_command"} run data modify storage tpa:tpa temp.output.menu_chat[-1].click_event set value {action:"run_command", command:""}
execute if data storage tpa:tpa temp.output.menu_remaining[0].action{type:"minecraft:run_command"} run data modify storage tpa:tpa temp.output.menu_chat[-1].click_event.command set from storage tpa:tpa temp.output.menu_remaining[0].action.command
execute if data storage tpa:tpa temp.output.menu_remaining[0].action{type:"minecraft:copy_to_clipboard"} run data modify storage tpa:tpa temp.output.menu_chat[-1].click_event set value {action:"copy_to_clipboard", value:""}
execute if data storage tpa:tpa temp.output.menu_remaining[0].action{type:"minecraft:copy_to_clipboard"} run data modify storage tpa:tpa temp.output.menu_chat[-1].click_event.value set from storage tpa:tpa temp.output.menu_remaining[0].action.value
execute if data storage tpa:tpa temp.output.menu_remaining[0].chat_command run data modify storage tpa:tpa temp.output.menu_chat[-1].click_event set value {action:"suggest_command", command:""}
execute if data storage tpa:tpa temp.output.menu_remaining[0].chat_command run data modify storage tpa:tpa temp.output.menu_chat[-1].click_event.command set from storage tpa:tpa temp.output.menu_remaining[0].chat_command
execute unless data storage tpa:tpa temp.output.menu_chat[-1].click_event run data modify storage tpa:tpa temp.output.menu_chat[-1].color set value "gray"
data remove storage tpa:tpa temp.output.menu_remaining[0]
execute if data storage tpa:tpa temp.output.menu_remaining[0] run function tpa:output/menu/append_action
