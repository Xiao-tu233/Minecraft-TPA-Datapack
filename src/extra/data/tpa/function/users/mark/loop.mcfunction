scoreboard players set #users.mark.matching_fields tpa.variables 0


execute if data storage tpa:tpa temp.users.mark.input.uid run function tpa:users/mark/check_uid
execute if data storage tpa:tpa temp.users.mark.input.uuid run function tpa:users/mark/check_uuid
execute if data storage tpa:tpa temp.users.mark.input.name run function tpa:users/mark/check_name

execute if score #users.mark.matching_fields tpa.variables = #users.mark.input_fields tpa.variables \
    run data modify storage tpa:tpa users[0].marked set from storage tpa:tpa temp.users.mark.input.mark_symbol

# Loop scan
data modify storage tpa:tpa users append from storage tpa:tpa users[0]
data remove storage tpa:tpa users[0]
execute unless data storage tpa:tpa users[0].sentinel run function tpa:users/mark/loop