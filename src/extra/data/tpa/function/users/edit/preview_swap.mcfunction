data modify storage tpa:tpa temp.output.menu.body.contents append value {text:"\n"}
data modify storage tpa:tpa temp.output.menu.body.contents append from storage tpa:tpa loaded_lang.users_edit_swap_prompt
data modify storage tpa:tpa temp.output.menu.body.contents append value {text:""}
data modify storage tpa:tpa temp.output.menu.body.contents[-1].text set from storage tpa:tpa temp.users_edit.destination.record.name
