# Macro input: {label: string, value: string, hover: string}
$tellraw @s ["  ", {text: "[", color: "white", extra: [{text: "$(label)", color: "gray"}, {text: "$(value)", color: "aqua", click_event: {action: "copy_to_clipboard", value: "$(value)"}, hover_event: {action: "show_text", value: "$(hover)"}}, "]"]}]
