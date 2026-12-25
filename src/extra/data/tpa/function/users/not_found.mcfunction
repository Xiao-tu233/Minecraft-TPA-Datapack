# Parent function: tpa:users/set_name/apply
data remove storage tpa:tpa menu[{marked:1b}]
function tpa:users/menu

data remove storage tpa:tpa temp.output
data modify storage tpa:tpa temp.output.arg set string storage tpa:tpa users[{marked:1b}].uid
data modify storage tpa:tpa temp.output.arg_hover set value ""
data modify storage tpa:tpa temp.output.langs set from storage tpa:tpa loaded_lang.users_not_found
function tpa:output/one_arg
