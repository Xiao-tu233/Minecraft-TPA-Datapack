# init players' options
execute unless score @s tpa.tpaccept_toggle = @s tpa.tpaccept_toggle run scoreboard players set @s tpa.tpaccept_toggle 0
execute unless score @s tpa.mute = @s tpa.mute run scoreboard players set @s tpa.mute 0
execute unless score @s tpa.output = @s tpa.output run scoreboard players set @s tpa.output 0
execute unless score @s tpa.selected_language matches 1.. run scoreboard players operation @s tpa.selected_language = #language tpa.config
function tpa:load_lang

scoreboard players set #can_choose tpa.variables 1
execute if score #player_lang tpa.config matches 0 if score #language tpa.config matches 1.. run scoreboard players set #can_choose tpa.variables 0

execute if score #can_choose tpa.variables matches 1 run tellraw @s {interpret: true, storage: "tpa:tpa", nbt: "loaded_lang.lang_button",click_event:{action:"run_command",command:"/trigger tpa.language set -1"},hover_event:{action:"show_text",value:{interpret: true, storage: "tpa:tpa", nbt: "loaded_lang.lang_button_hoverevent"}}}

