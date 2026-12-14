# Parent function: tpa:book/each_lines, tpa:book/store_interaction_context, tpa:first_join, tpa:here, tpa:home, tpa:dialog(1.12.6+)
# @return: data storage tpa:tpa temp.name
tag @s add self
data remove storage tpa:tpa temp.text
data remove storage tpa:tpa temp.name

execute unless entity @n[type=minecraft:text_display,tag=tpa.text_display] if score #debug_mode tpa.config matches 1 run tellraw @a ["[§bTPA§r] §6 Debug§r:  Text Displayer Entity not found. Please try to reload the datapack. "]

data modify entity @n[type=minecraft:text_display,tag=tpa.text_display] text set value {selector:"@p[tag=self]"}

# Remove a quote by using macro function
function tpa:get_name_macro with entity @n[type=minecraft:text_display,tag=tpa.text_display]
  # Use key insertion instead of name because key text become empty string when a player was in a team with a team color
data modify storage tpa:tpa temp.name set from storage tpa:tpa temp.name.insertion

# debug
execute if score #debug_mode tpa.config matches 1 run tellraw @a ["[§bTPA§r] §6 Debug§r: Got name: ",{interpret: true, storage:"tpa:tpa",nbt:"temp.name"}]

tag @s remove self
