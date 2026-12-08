# An upgraded world can still have player scores with no users index entry.
execute store result storage tpa:tpa temp.users.input.uid int 1 run scoreboard players get @s tpa.uid
function tpa:users/get
scoreboard players operation #users.join.by_uid tpa.variables = #users.result tpa.variables
execute if score #users.join.by_uid tpa.variables matches 0 run function tpa:users/ensure/add
execute if score #users.join.by_uid tpa.variables matches 1 run function tpa:users/ensure/check_uid
execute if score #users.join.by_uid tpa.variables matches 2.. run function tpa:users/ensure/conflict
