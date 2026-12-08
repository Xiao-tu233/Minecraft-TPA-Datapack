# The registration replaces an empty slot or a previously removed profile.
data modify storage tpa:tpa temp.users.candidate set from storage tpa:tpa temp.users_edit.draft
function tpa:users/register_new
execute if score #users.result tpa.variables matches 1 run scoreboard players set #users.edit.applied tpa.variables 1
