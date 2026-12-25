# Input: temp.users.mark.input: {uid: int, name: string, uuid: int[4], mark_symbol: byte}
# Output: users[{marked:(mark_symbol, default 1b)}]

#   Every input field except mark_symbol is a filter to mark
#   Mark_symbol is defaulted as 1, but you can input it to specify a different one
data remove storage tpa:tpa users[].marked

# Default mark_symbol
data modify storage tpa:tpa temp.users.mark.input_ set value {mark_symbol: 1b}
data modify storage tpa:tpa temp.users.mark.input_ merge from storage tpa:tpa temp.users.mark.input
data modify storage tpa:tpa temp.users.mark.input set from storage tpa:tpa temp.users.mark.input_

# Parse inputs
execute store result score #users.mark.input_fields tpa.variables run data get storage tpa:tpa temp.users.mark.input
# input contains mark_symbol so minus 1
    scoreboard players remove #users.mark.input_fields tpa.variables 1
execute store result score #users.mark.target_uid tpa.variables run data get storage tpa:tpa temp.users.mark.input.uid
execute store result score #users.mark.target_uuid_msbhi tpa.variables run data get storage tpa:tpa temp.users.mark.input.uuid[0]
execute store result score #users.mark.target_uuid_msblo tpa.variables run data get storage tpa:tpa temp.users.mark.input.uuid[1]
execute store result score #users.mark.target_uuid_lsbhi tpa.variables run data get storage tpa:tpa temp.users.mark.input.uuid[2]
execute store result score #users.mark.target_uuid_lsblo tpa.variables run data get storage tpa:tpa temp.users.mark.input.uuid[3]

data modify storage tpa:tpa users append value {sentinel: 1b}
execute unless data storage tpa:tpa users[0].sentinel run function tpa:users/mark/loop

data remove storage tpa:tpa users[{sentinel:1b}]