# Parent function: tpa:users/set_name/confirm

scoreboard players operation #menu.uid tpa.variables = @s tpa.uid
function tpa:menu/mark

scoreboard players set #users.set_name.slot tpa.variables -1
execute store result score #users.index tpa.variables run data get storage tpa:tpa buttons[0].operation.users.set_name
function tpa:users/set_name