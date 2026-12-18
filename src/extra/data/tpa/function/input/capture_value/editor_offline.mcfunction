# Parent function: tpa:input/capture_value/listening
scoreboard players operation #target_lang tpa.variables = #language tpa.config
function tpa:load_lang

data remove storage tpa:tpa temp.output
data modify storage tpa:tpa temp.output set value ["_PLACEHOLDER_LANG_0", "_PLACEHOLDER_EDITOR", "(UID:", "_PLACEHOLDER_UID", ")", "_PLACEHOLDER_LANG_1"]
data modify storage tpa:tpa temp.output[0] set from storage tpa:tpa loaded_lang.input_editor_offline[0]
data remove storage tpa:tpa temp.name
execute as @p[tag=tpa.input.editor] run function tpa:get_name
data modify storage tpa:tpa temp.output[1] set from storage tpa:tpa temp.name
data modify storage tpa:tpa temp.output[3] set from storage tpa:tpa temp.input.editor
data modify storage tpa:tpa temp.output[5] set from storage tpa:tpa loaded_lang.input_editor_offline[1]

function tpa:output/anouncement

data remove storage tpa:tpa temp.input