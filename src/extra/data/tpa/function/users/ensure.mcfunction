# Parent function: tpa:on_join

data remove storage tpa:tpa temp.users.mark.input
data modify storage tpa:tpa temp.users.mark.input.uuid set from entity @s UUID
function tpa:users/mark

execute if data storage tpa:tpa users[{marked:1b}] run function tpa:users/ensure/uuid_matched