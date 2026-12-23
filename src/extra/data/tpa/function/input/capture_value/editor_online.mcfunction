# Parent function: tpa:input/capture_value/listening

function tpa:load_lang


execute if data storage tpa:tpa temp.input{locked:1b} run function tpa:input/capture_value/locked
execute unless data storage tpa:tpa temp.input{locked:1b} run function tpa:input/capture_value/available
