data modify storage tpa:tpa temp.users.candidate set from storage tpa:tpa temp.users.result
data modify storage tpa:tpa temp.users.candidate.name set from storage tpa:tpa menu[{marked:1b}].input
data remove storage tpa:tpa temp.input
function tpa:users/set

data remove storage tpa:tpa menu[{marked:1b}]
function tpa:users/menu

data modify storage tpa:tpa temp.output.args set value []
data modify storage tpa:tpa temp.output.args append string storage tpa:tpa temp.users.candidate.uid
data modify storage tpa:tpa temp.output.args append from storage tpa:tpa temp.users.candidate.name
data modify storage tpa:tpa temp.output.arg_hovers set value ["", ""]
data modify storage tpa:tpa temp.output.langs set from storage tpa:tpa loaded_lang.users_set_name_apply
data modify storage tpa:tpa temp.output.langs_format set from storage tpa:tpa loaded_lang.users_set_name_apply_format
function tpa:output/two_args
