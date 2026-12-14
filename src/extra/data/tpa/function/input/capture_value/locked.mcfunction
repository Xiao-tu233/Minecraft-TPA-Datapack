# Parent function: tpa:input/capture_value

data remove storage tpa:tpa temp.output
data modify storage tpa:tpa temp.output set from storage tpa:tpa loaded_lang.input_locked
function tpa:output/standard