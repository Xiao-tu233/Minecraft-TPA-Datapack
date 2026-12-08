# Consume skipped entries before appending an eligible row.
execute if score #users.picker.skip tpa.variables matches ..0 if data storage tpa:tpa temp.users_picker.remaining[0].uuid run data modify storage tpa:tpa temp.users_picker.page append from storage tpa:tpa temp.users_picker.remaining[0]
execute if data storage tpa:tpa temp.users_picker.remaining[0].uuid run scoreboard players remove #users.picker.skip tpa.variables 1
data remove storage tpa:tpa temp.users_picker.remaining[0]
execute store result score #users.picker.count tpa.variables run data get storage tpa:tpa temp.users_picker.page
execute if score #users.picker.count tpa.variables matches ..4 if data storage tpa:tpa temp.users_picker.remaining[0] run function tpa:users/edit/pick_loop
