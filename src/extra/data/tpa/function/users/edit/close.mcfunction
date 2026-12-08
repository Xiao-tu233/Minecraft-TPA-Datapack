execute if score #users.input_owner tpa.variables = @s tpa.uid run data remove storage tpa:tpa temp.users_mailbox
execute if score #users.input_owner tpa.variables = @s tpa.uid run scoreboard players reset #users.input_owner tpa.variables
function tpa:users/menu
