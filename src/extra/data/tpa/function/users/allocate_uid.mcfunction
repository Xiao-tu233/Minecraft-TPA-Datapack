# Parent function: tpa:first_join

# Allocate vt. means to set aside or distribute something for a particular purpose.

data modify storage tpa:tpa users append value {marked:1b}
execute store result storage tpa:tpa users[{marked:1b}].uid int 1 run scoreboard players get #global_current tpa.variables
scoreboard players operation @s tpa.uid = #global_current tpa.variables
scoreboard players add #global_current tpa.uid 1