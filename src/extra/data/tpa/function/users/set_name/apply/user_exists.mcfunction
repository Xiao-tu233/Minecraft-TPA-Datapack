# Parent function: tpa:users/set_name/apply
data modify storage tpa:tpa users[{marked:1b}].name set from storage tpa:tpa temp.input
function tpa:users/menu

data modify storage tpa:tpa temp.output.args set value []
data modify storage tpa:tpa temp.output.args append string storage tpa:tpa users[{marked:1b}].uid
data modify storage tpa:tpa temp.output.args append from storage tpa:tpa users[{marked:1b}].name
data modify storage tpa:tpa temp.output.arg_hovers set value ["", ""]
data modify storage tpa:tpa temp.output.langs set from storage tpa:tpa loaded_lang.users_set_name_apply
data modify storage tpa:tpa temp.output.langs_format set from storage tpa:tpa loaded_lang.users_set_name_apply_format
function tpa:output/two_args
