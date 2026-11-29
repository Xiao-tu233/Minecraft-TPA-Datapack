# Parent function: tpa:users/menu
data modify storage tpa:tpa temp.output.menu.actions[{action:{command:"/function tpa:users/page/previous"}}].brackets set from storage tpa:tpa temp.output_components.button_brackets.disabled
data modify storage tpa:tpa temp.output.menu.actions[{action:{command:"/function tpa:users/page/previous"}}].tooltip set from storage tpa:tpa loaded_lang.users_selector_button_previous_page_notexists_hoverevent
data modify storage tpa:tpa temp.output.menu.actions[{action:{command:"/function tpa:users/page/previous"}}].slot_key set value "previous_page"
data remove storage tpa:tpa temp.output.menu.actions[{action:{command:"/function tpa:users/page/previous"}}].action