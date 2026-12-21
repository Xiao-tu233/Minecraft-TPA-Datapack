# Parent function: tpa:input/capture_value

scoreboard players set #menu.uid tpa.variables 0
execute if data storage tpa:tpa temp.input.editor store result score #menu.uid tpa.variables run data get storage tpa:tpa temp.input.editor
function tpa:menu/mark

data modify storage tpa:tpa temp.input.locked set value 1b
data modify storage tpa:tpa menu[{marked:1b}].input set from storage tpa:tpa temp.input.value
data modify storage tpa:tpa temp.operation set from storage tpa:tpa menu[{marked:1b}].buttons[{input: 1b}].operation
scoreboard players set #input.parse_with_permission tpa.variables 1
function tpa:input/parse_operation

data remove storage tpa:tpa menu[{marked:1b}].marked

data remove storage tpa:tpa temp.output
data modify storage tpa:tpa temp.output.langs set from storage tpa:tpa loaded_lang.input_captured
data modify storage tpa:tpa temp.output.arg set from storage tpa:tpa temp.input.value
function tpa:output/one_arg
