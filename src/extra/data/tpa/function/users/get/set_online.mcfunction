# Parent function: tpa:users/get

data modify storage tpa:tpa temp.users.result.online set value 0b
execute as @a if score @s tpa.uid = #users.uid tpa.variables run data modify storage tpa:tpa temp.users.result.online set value 1b
