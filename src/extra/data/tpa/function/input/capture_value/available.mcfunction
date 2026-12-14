# Parent function: tpa:input/capture_value

data modify storage tpa:tpa temp.uid set from storage tpa:tpa temp.input.editor
function tpa:menu/mark

data modify storage tpa:tpa temp.menu[{marked:1b}].buttons[{input: {receiving: 1b}}].input set from storage tpa:tpa temp.input.value
data remove storage tpa:tpa temp.menu[{marked:1b}].marked

data remove storage tpa:tpa temp.output
data modify storage tpa:tpa temp.output.langs set from storage tpa:tpa loaded_lang.input_captured
data modify storage tpa:tpa temp.output.arg set from storage tpa:tpa temp.input.value
function tpa:output/one_arg