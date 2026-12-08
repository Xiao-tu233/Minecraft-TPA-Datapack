# Private: five user records per page; empty storage keeps page 1 available.
# TODO: the UID-slot menu must replace this record-count bound with a UID bound.
# UID pages include removed slots and pending registrations.
scoreboard players operation #users.total tpa.variables = #global_current tpa.uid
scoreboard players remove #users.total tpa.variables 1
scoreboard players set #users.page_size tpa.variables 5
scoreboard players operation #users.total_pages tpa.variables = #users.total tpa.variables
scoreboard players add #users.total_pages tpa.variables 4
scoreboard players operation #users.total_pages tpa.variables /= #users.page_size tpa.variables
execute if score #users.total_pages tpa.variables matches ..0 run scoreboard players set #users.total_pages tpa.variables 1
