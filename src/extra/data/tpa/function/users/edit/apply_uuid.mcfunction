data modify storage tpa:tpa temp.users.candidate set value {}
data modify storage tpa:tpa temp.users.candidate.uid set from storage tpa:tpa temp.users_edit.selected.uid
data modify storage tpa:tpa temp.users.candidate.uuid set from storage tpa:tpa temp.users_edit.draft
function tpa:users/set_uuid
execute if score #users.result tpa.variables matches 1 run scoreboard players set #users.edit.applied tpa.variables 1
