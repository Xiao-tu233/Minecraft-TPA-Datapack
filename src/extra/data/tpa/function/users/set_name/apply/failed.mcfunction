# Parent function: tpa:users/set_name/apply

data remove storage tpa:tpa menu[{marked:1b}].marked
execute if score #debug_mode tpa.config matches 1 run tellraw @a ["[§bTPA§r] §6Debug§r: users/set_name/apply failed for UID ", {storage: "tpa:tpa", nbt: "temp.users.input.uid"}, "; users result: ", {score: {name: "#users.result", objective: "tpa.variables"}}]
