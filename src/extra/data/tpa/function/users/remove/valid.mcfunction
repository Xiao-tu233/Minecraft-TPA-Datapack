data modify storage tpa:tpa temp.users.write set value {vacant:1b}
data modify storage tpa:tpa temp.users.write.uid set from storage tpa:tpa temp.users.result.uid
scoreboard players set #users.mode tpa.variables 4
function tpa:users/scan
execute if score #users.result tpa.variables matches 1 run function tpa:users/page/remove
