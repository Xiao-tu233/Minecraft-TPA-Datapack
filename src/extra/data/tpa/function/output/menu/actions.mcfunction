# Render arbitrary submenu actions without interpolating commands.
data modify storage tpa:tpa temp.output.menu_chat set value [{text:""}]
data modify storage tpa:tpa temp.output.menu_remaining set from storage tpa:tpa temp.output.menu.actions
execute if data storage tpa:tpa temp.output.menu_remaining[0] run function tpa:output/menu/append_action
tellraw @s [{storage:"tpa:tpa", nbt:"temp.output.menu.title", interpret:true}, "\n", {storage:"tpa:tpa", nbt:"temp.output.menu.body.contents", interpret:true}]
tellraw @s {storage:"tpa:tpa", nbt:"temp.output.menu_chat", interpret:true}
