# Parent function: tpa:users/mark/loop

execute store result score #users.mark.current_uuid_msbhi tpa.variables run data get storage tpa:tpa users[0].uuid[0]
execute store result score #users.mark.current_uuid_msblo tpa.variables run data get storage tpa:tpa users[0].uuid[1]
execute store result score #users.mark.current_uuid_lsbhi tpa.variables run data get storage tpa:tpa users[0].uuid[2]
execute store result score #users.mark.current_uuid_lsblo tpa.variables run data get storage tpa:tpa users[0].uuid[3]
execute if score #users.mark.target_uuid_msbhi tpa.variables = #users.mark.current_uuid_msbhi tpa.variables if score #users.mark.target_uuid_msblo tpa.variables = #users.mark.current_uuid_msblo tpa.variables \
    if score #users.mark.target_uuid_lsbhi tpa.variables = #users.mark.current_uuid_lsbhi tpa.variables if score #users.mark.target_uuid_lsblo tpa.variables = #users.mark.current_uuid_lsblo tpa.variables \
    run scoreboard players add #users.mark.matching_fields tpa.variables 1