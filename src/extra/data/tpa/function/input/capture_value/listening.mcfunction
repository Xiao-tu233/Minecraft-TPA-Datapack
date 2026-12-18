# Parent function: tpa:input/capture_value
execute store result score #input.editor tpa.variables run data get storage tpa:tpa temp.input.editor
execute as @a if score #input.editor tpa.variables = @s tpa.uid run tag @s add tpa.input.editor

execute as @p[tag=tpa.input.editor] run function tpa:input/capture_value/editor_online
execute unless entity @p[tag=tpa.input.editor] run function tpa:input/capture_value/editor_offline

tag @a remove tpa.input.editor