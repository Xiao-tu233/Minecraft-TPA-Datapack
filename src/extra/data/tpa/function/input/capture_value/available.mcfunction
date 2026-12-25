# Parent function: tpa:input/capture_value

data remove storage tpa:tpa temp.menu.mark.input
execute if data storage tpa:tpa temp.input.editor store result storage tpa:tpa temp.menu.mark.input.uid int 1 run data get storage tpa:tpa temp.input.editor
function tpa:menu/mark

execute if score #debug_mode tpa.config matches 1 run tellraw @a {translate: "[§bTPA§r] §6Debug§r: Captured input value \"%s\" from player %s", with: [{storage: "tpa:tpa", nbt: "temp.input.value"}, {selector: "@s"}]}

data modify storage tpa:tpa temp.input.locked set value 1b
data modify storage tpa:tpa menu[{marked:1b}].input set from storage tpa:tpa temp.input.value
data modify storage tpa:tpa temp.operation set from storage tpa:tpa menu[{marked:1b}].buttons[{input: 1b}].operation
scoreboard players set #input.parse_with_permission tpa.variables 1
function tpa:input/parse_operation

data remove storage tpa:tpa menu[{marked:1b}].marked