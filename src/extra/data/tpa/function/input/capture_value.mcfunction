# Parent function: tpa:tick
# Captures value from the public mailbox tpa:tpa temp.input.value
execute unless data storage tpa:tpa temp.input.editor if score #debug_mode tpa.config matches 1 run tellraw @a \
    {translate: "[§bTPA§r] §6Debug§r: Input value captured while no editor is active: %s ", with: [{storage: "tpa:tpa", nbt: "temp.input.value"}]}

execute if data storage tpa:tpa temp.input.editor run function tpa:input/capture_value/listening

data remove storage tpa:tpa temp.input.value