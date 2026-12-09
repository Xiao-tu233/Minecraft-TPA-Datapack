# Parent function: tpa:output/menu
data remove storage tpa:tpa temp.args
data modify storage tpa:tpa temp.args.uuid_copy_msbhi_copy_value set from storage tpa:tpa temp.output.menu.actions[{slot_key: "uuid_copy_msbhi"}].action.value
data modify storage tpa:tpa temp.args.uuid_copy_msblo_copy_value set from storage tpa:tpa temp.output.menu.actions[{slot_key: "uuid_copy_msblo"}].action.value
data modify storage tpa:tpa temp.args.uuid_copy_lsbhi_copy_value set from storage tpa:tpa temp.output.menu.actions[{slot_key: "uuid_copy_lsbhi"}].action.value
data modify storage tpa:tpa temp.args.uuid_copy_lsblo_copy_value set from storage tpa:tpa temp.output.menu.actions[{slot_key: "uuid_copy_lsblo"}].action.value

function tpa:output/menu/line_1_macro with storage tpa:tpa temp.args
