# Parent function: tpa:users/mark/loop

scoreboard players set #users.mark.current_name_doesnt_match tpa.variables 0
data modify storage tpa:tpa temp.users.mark.current_name set from storage tpa:tpa users[0].name
execute store result score #users.mark.current_name_doesnt_match tpa.variables run data modify storage tpa:tpa temp.users.mark.current_name set from storage tpa:tpa temp.users.mark.input.name
execute if score #users.mark.current_name_doesnt_match tpa.variables matches 0 run scoreboard players add #users.mark.matching_fields tpa.variables 1