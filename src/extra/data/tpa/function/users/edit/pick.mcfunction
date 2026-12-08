function tpa:users/ui/submenu
data modify storage tpa:tpa temp.output.menu.body.contents append value {text:"\n"}
data modify storage tpa:tpa temp.output.menu.body.contents append from storage tpa:tpa loaded_lang.users_edit_pick
data modify storage tpa:tpa temp.users_picker set value {remaining:[], page:[]}
data modify storage tpa:tpa temp.users_picker.remaining set from storage tpa:tpa users
data remove storage tpa:tpa temp.users_picker.remaining[{vacant:1b}]
data remove storage tpa:tpa temp.users_picker.remaining[{pending:1b}]
scoreboard players set #users.picker.page tpa.variables 1
execute if data storage tpa:tpa temp.users_ui.edit.pick_page store result score #users.picker.page tpa.variables run data get storage tpa:tpa temp.users_ui.edit.pick_page
scoreboard players operation #users.picker.skip tpa.variables = #users.picker.page tpa.variables
scoreboard players remove #users.picker.skip tpa.variables 1
scoreboard players operation #users.picker.skip tpa.variables *= #5 tpa.variables
scoreboard players set #users.picker.count tpa.variables 0
execute if data storage tpa:tpa temp.users_picker.remaining[0] run function tpa:users/edit/pick_loop
data modify storage tpa:tpa temp.users_ui.edit.choices set from storage tpa:tpa temp.users_picker.page
function tpa:users/ui/save
execute unless data storage tpa:tpa temp.users_picker.page[0] run data modify storage tpa:tpa temp.output.menu.actions prepend value {label:""}
execute unless data storage tpa:tpa temp.users_picker.page[0] run data modify storage tpa:tpa temp.output.menu.actions[0].label set from storage tpa:tpa loaded_lang.users_edit_pick_none
execute if data storage tpa:tpa temp.users_picker.page[0] run data modify storage tpa:tpa temp.output.menu.actions insert 0 value {label:[{text:""},{text:" #"}, {text:""}], action:{type:"minecraft:run_command",command:"/function tpa:users/select_existed/choose_0"}}
execute if data storage tpa:tpa temp.users_picker.page[0] run data modify storage tpa:tpa temp.output.menu.actions[0].label[0].text set from storage tpa:tpa temp.users_picker.page[0].name
execute if data storage tpa:tpa temp.users_picker.page[0] run data modify storage tpa:tpa temp.output.menu.actions[0].label[2].text set string storage tpa:tpa temp.users_picker.page[0].uid
execute if data storage tpa:tpa temp.users_picker.page[1] run data modify storage tpa:tpa temp.output.menu.actions insert 1 value {label:[{text:""},{text:" #"}, {text:""}], action:{type:"minecraft:run_command",command:"/function tpa:users/select_existed/choose_1"}}
execute if data storage tpa:tpa temp.users_picker.page[1] run data modify storage tpa:tpa temp.output.menu.actions[1].label[0].text set from storage tpa:tpa temp.users_picker.page[1].name
execute if data storage tpa:tpa temp.users_picker.page[1] run data modify storage tpa:tpa temp.output.menu.actions[1].label[2].text set string storage tpa:tpa temp.users_picker.page[1].uid
execute if data storage tpa:tpa temp.users_picker.page[2] run data modify storage tpa:tpa temp.output.menu.actions insert 2 value {label:[{text:""},{text:" #"}, {text:""}], action:{type:"minecraft:run_command",command:"/function tpa:users/select_existed/choose_2"}}
execute if data storage tpa:tpa temp.users_picker.page[2] run data modify storage tpa:tpa temp.output.menu.actions[2].label[0].text set from storage tpa:tpa temp.users_picker.page[2].name
execute if data storage tpa:tpa temp.users_picker.page[2] run data modify storage tpa:tpa temp.output.menu.actions[2].label[2].text set string storage tpa:tpa temp.users_picker.page[2].uid
execute if data storage tpa:tpa temp.users_picker.page[3] run data modify storage tpa:tpa temp.output.menu.actions insert 3 value {label:[{text:""},{text:" #"}, {text:""}], action:{type:"minecraft:run_command",command:"/function tpa:users/select_existed/choose_3"}}
execute if data storage tpa:tpa temp.users_picker.page[3] run data modify storage tpa:tpa temp.output.menu.actions[3].label[0].text set from storage tpa:tpa temp.users_picker.page[3].name
execute if data storage tpa:tpa temp.users_picker.page[3] run data modify storage tpa:tpa temp.output.menu.actions[3].label[2].text set string storage tpa:tpa temp.users_picker.page[3].uid
execute if data storage tpa:tpa temp.users_picker.page[4] run data modify storage tpa:tpa temp.output.menu.actions insert 4 value {label:[{text:""},{text:" #"}, {text:""}], action:{type:"minecraft:run_command",command:"/function tpa:users/select_existed/choose_4"}}
execute if data storage tpa:tpa temp.users_picker.page[4] run data modify storage tpa:tpa temp.output.menu.actions[4].label[0].text set from storage tpa:tpa temp.users_picker.page[4].name
execute if data storage tpa:tpa temp.users_picker.page[4] run data modify storage tpa:tpa temp.output.menu.actions[4].label[2].text set string storage tpa:tpa temp.users_picker.page[4].uid
execute if score #users.picker.page tpa.variables matches 2.. run data modify storage tpa:tpa temp.output.menu.actions append value {label:"",action:{type:"minecraft:run_command",command:"/function tpa:users/select_existed/previous"}}
execute if score #users.picker.page tpa.variables matches 2.. run data modify storage tpa:tpa temp.output.menu.actions[-1].label set from storage tpa:tpa loaded_lang.users_selector_button_previous_page
execute if data storage tpa:tpa temp.users_picker.remaining[0] run data modify storage tpa:tpa temp.output.menu.actions append value {label:"",action:{type:"minecraft:run_command",command:"/function tpa:users/select_existed/next"}}
execute if data storage tpa:tpa temp.users_picker.remaining[0] run data modify storage tpa:tpa temp.output.menu.actions[-1].label set from storage tpa:tpa loaded_lang.users_selector_button_next_page
function tpa:output/menu
