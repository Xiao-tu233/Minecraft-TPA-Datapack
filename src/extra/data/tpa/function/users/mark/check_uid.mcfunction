# Parent function: tpa:users/mark/loop

execute store result score #users.mark.current_uid tpa.variables run data get storage tpa:tpa users[0].uid
execute if score #users.mark.target_uid tpa.variables = #users.mark.current_uid tpa.variables run scoreboard players add #users.mark.matching_fields tpa.variables 1