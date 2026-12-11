# Public: get one button from a player's current menu snapshot.
# Inputs:
#   #menu.uid    player UID
#   #menu.index  one-based menu slot (1..50); buttons[0] is reserved/unused
# Outputs:
#   temp.menu.button  copied button, or {} when the record/index is absent
#   #menu.button_found 1 when the indexed button exists, otherwise 0

data modify storage tpa:tpa temp.menu.button set value {}
data remove storage tpa:tpa temp.menu_record
scoreboard players set #menu.button_found tpa.variables 0
scoreboard players set #menu.mode tpa.variables 0
# Convert the public one-based slot to the zero-based NBT list index used below.
# Invalid slots are changed to an out-of-range value so no button can match.
execute unless score #menu.index tpa.variables matches 1..50 run scoreboard players set #menu.index tpa.variables 9999
execute if score #menu.index tpa.variables matches 1..50 run scoreboard players remove #menu.index tpa.variables 1
function tpa:menu/scan

execute if score #menu.index tpa.variables matches 0 if data storage tpa:tpa temp.menu_record.buttons[0] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[0]
execute if score #menu.index tpa.variables matches 0 if data storage tpa:tpa temp.menu_record.buttons[0] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 1 if data storage tpa:tpa temp.menu_record.buttons[1] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[1]
execute if score #menu.index tpa.variables matches 1 if data storage tpa:tpa temp.menu_record.buttons[1] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 2 if data storage tpa:tpa temp.menu_record.buttons[2] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[2]
execute if score #menu.index tpa.variables matches 2 if data storage tpa:tpa temp.menu_record.buttons[2] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 3 if data storage tpa:tpa temp.menu_record.buttons[3] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[3]
execute if score #menu.index tpa.variables matches 3 if data storage tpa:tpa temp.menu_record.buttons[3] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 4 if data storage tpa:tpa temp.menu_record.buttons[4] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[4]
execute if score #menu.index tpa.variables matches 4 if data storage tpa:tpa temp.menu_record.buttons[4] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 5 if data storage tpa:tpa temp.menu_record.buttons[5] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[5]
execute if score #menu.index tpa.variables matches 5 if data storage tpa:tpa temp.menu_record.buttons[5] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 6 if data storage tpa:tpa temp.menu_record.buttons[6] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[6]
execute if score #menu.index tpa.variables matches 6 if data storage tpa:tpa temp.menu_record.buttons[6] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 7 if data storage tpa:tpa temp.menu_record.buttons[7] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[7]
execute if score #menu.index tpa.variables matches 7 if data storage tpa:tpa temp.menu_record.buttons[7] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 8 if data storage tpa:tpa temp.menu_record.buttons[8] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[8]
execute if score #menu.index tpa.variables matches 8 if data storage tpa:tpa temp.menu_record.buttons[8] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 9 if data storage tpa:tpa temp.menu_record.buttons[9] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[9]
execute if score #menu.index tpa.variables matches 9 if data storage tpa:tpa temp.menu_record.buttons[9] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 10 if data storage tpa:tpa temp.menu_record.buttons[10] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[10]
execute if score #menu.index tpa.variables matches 10 if data storage tpa:tpa temp.menu_record.buttons[10] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 11 if data storage tpa:tpa temp.menu_record.buttons[11] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[11]
execute if score #menu.index tpa.variables matches 11 if data storage tpa:tpa temp.menu_record.buttons[11] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 12 if data storage tpa:tpa temp.menu_record.buttons[12] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[12]
execute if score #menu.index tpa.variables matches 12 if data storage tpa:tpa temp.menu_record.buttons[12] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 13 if data storage tpa:tpa temp.menu_record.buttons[13] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[13]
execute if score #menu.index tpa.variables matches 13 if data storage tpa:tpa temp.menu_record.buttons[13] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 14 if data storage tpa:tpa temp.menu_record.buttons[14] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[14]
execute if score #menu.index tpa.variables matches 14 if data storage tpa:tpa temp.menu_record.buttons[14] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 15 if data storage tpa:tpa temp.menu_record.buttons[15] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[15]
execute if score #menu.index tpa.variables matches 15 if data storage tpa:tpa temp.menu_record.buttons[15] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 16 if data storage tpa:tpa temp.menu_record.buttons[16] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[16]
execute if score #menu.index tpa.variables matches 16 if data storage tpa:tpa temp.menu_record.buttons[16] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 17 if data storage tpa:tpa temp.menu_record.buttons[17] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[17]
execute if score #menu.index tpa.variables matches 17 if data storage tpa:tpa temp.menu_record.buttons[17] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 18 if data storage tpa:tpa temp.menu_record.buttons[18] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[18]
execute if score #menu.index tpa.variables matches 18 if data storage tpa:tpa temp.menu_record.buttons[18] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 19 if data storage tpa:tpa temp.menu_record.buttons[19] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[19]
execute if score #menu.index tpa.variables matches 19 if data storage tpa:tpa temp.menu_record.buttons[19] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 20 if data storage tpa:tpa temp.menu_record.buttons[20] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[20]
execute if score #menu.index tpa.variables matches 20 if data storage tpa:tpa temp.menu_record.buttons[20] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 21 if data storage tpa:tpa temp.menu_record.buttons[21] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[21]
execute if score #menu.index tpa.variables matches 21 if data storage tpa:tpa temp.menu_record.buttons[21] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 22 if data storage tpa:tpa temp.menu_record.buttons[22] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[22]
execute if score #menu.index tpa.variables matches 22 if data storage tpa:tpa temp.menu_record.buttons[22] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 23 if data storage tpa:tpa temp.menu_record.buttons[23] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[23]
execute if score #menu.index tpa.variables matches 23 if data storage tpa:tpa temp.menu_record.buttons[23] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 24 if data storage tpa:tpa temp.menu_record.buttons[24] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[24]
execute if score #menu.index tpa.variables matches 24 if data storage tpa:tpa temp.menu_record.buttons[24] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 25 if data storage tpa:tpa temp.menu_record.buttons[25] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[25]
execute if score #menu.index tpa.variables matches 25 if data storage tpa:tpa temp.menu_record.buttons[25] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 26 if data storage tpa:tpa temp.menu_record.buttons[26] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[26]
execute if score #menu.index tpa.variables matches 26 if data storage tpa:tpa temp.menu_record.buttons[26] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 27 if data storage tpa:tpa temp.menu_record.buttons[27] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[27]
execute if score #menu.index tpa.variables matches 27 if data storage tpa:tpa temp.menu_record.buttons[27] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 28 if data storage tpa:tpa temp.menu_record.buttons[28] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[28]
execute if score #menu.index tpa.variables matches 28 if data storage tpa:tpa temp.menu_record.buttons[28] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 29 if data storage tpa:tpa temp.menu_record.buttons[29] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[29]
execute if score #menu.index tpa.variables matches 29 if data storage tpa:tpa temp.menu_record.buttons[29] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 30 if data storage tpa:tpa temp.menu_record.buttons[30] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[30]
execute if score #menu.index tpa.variables matches 30 if data storage tpa:tpa temp.menu_record.buttons[30] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 31 if data storage tpa:tpa temp.menu_record.buttons[31] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[31]
execute if score #menu.index tpa.variables matches 31 if data storage tpa:tpa temp.menu_record.buttons[31] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 32 if data storage tpa:tpa temp.menu_record.buttons[32] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[32]
execute if score #menu.index tpa.variables matches 32 if data storage tpa:tpa temp.menu_record.buttons[32] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 33 if data storage tpa:tpa temp.menu_record.buttons[33] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[33]
execute if score #menu.index tpa.variables matches 33 if data storage tpa:tpa temp.menu_record.buttons[33] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 34 if data storage tpa:tpa temp.menu_record.buttons[34] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[34]
execute if score #menu.index tpa.variables matches 34 if data storage tpa:tpa temp.menu_record.buttons[34] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 35 if data storage tpa:tpa temp.menu_record.buttons[35] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[35]
execute if score #menu.index tpa.variables matches 35 if data storage tpa:tpa temp.menu_record.buttons[35] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 36 if data storage tpa:tpa temp.menu_record.buttons[36] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[36]
execute if score #menu.index tpa.variables matches 36 if data storage tpa:tpa temp.menu_record.buttons[36] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 37 if data storage tpa:tpa temp.menu_record.buttons[37] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[37]
execute if score #menu.index tpa.variables matches 37 if data storage tpa:tpa temp.menu_record.buttons[37] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 38 if data storage tpa:tpa temp.menu_record.buttons[38] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[38]
execute if score #menu.index tpa.variables matches 38 if data storage tpa:tpa temp.menu_record.buttons[38] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 39 if data storage tpa:tpa temp.menu_record.buttons[39] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[39]
execute if score #menu.index tpa.variables matches 39 if data storage tpa:tpa temp.menu_record.buttons[39] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 40 if data storage tpa:tpa temp.menu_record.buttons[40] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[40]
execute if score #menu.index tpa.variables matches 40 if data storage tpa:tpa temp.menu_record.buttons[40] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 41 if data storage tpa:tpa temp.menu_record.buttons[41] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[41]
execute if score #menu.index tpa.variables matches 41 if data storage tpa:tpa temp.menu_record.buttons[41] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 42 if data storage tpa:tpa temp.menu_record.buttons[42] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[42]
execute if score #menu.index tpa.variables matches 42 if data storage tpa:tpa temp.menu_record.buttons[42] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 43 if data storage tpa:tpa temp.menu_record.buttons[43] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[43]
execute if score #menu.index tpa.variables matches 43 if data storage tpa:tpa temp.menu_record.buttons[43] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 44 if data storage tpa:tpa temp.menu_record.buttons[44] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[44]
execute if score #menu.index tpa.variables matches 44 if data storage tpa:tpa temp.menu_record.buttons[44] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 45 if data storage tpa:tpa temp.menu_record.buttons[45] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[45]
execute if score #menu.index tpa.variables matches 45 if data storage tpa:tpa temp.menu_record.buttons[45] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 46 if data storage tpa:tpa temp.menu_record.buttons[46] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[46]
execute if score #menu.index tpa.variables matches 46 if data storage tpa:tpa temp.menu_record.buttons[46] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 47 if data storage tpa:tpa temp.menu_record.buttons[47] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[47]
execute if score #menu.index tpa.variables matches 47 if data storage tpa:tpa temp.menu_record.buttons[47] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 48 if data storage tpa:tpa temp.menu_record.buttons[48] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[48]
execute if score #menu.index tpa.variables matches 48 if data storage tpa:tpa temp.menu_record.buttons[48] run scoreboard players set #menu.button_found tpa.variables 1
execute if score #menu.index tpa.variables matches 49 if data storage tpa:tpa temp.menu_record.buttons[49] run data modify storage tpa:tpa temp.menu.button set from storage tpa:tpa temp.menu_record.buttons[49]
execute if score #menu.index tpa.variables matches 49 if data storage tpa:tpa temp.menu_record.buttons[49] run scoreboard players set #menu.button_found tpa.variables 1

data remove storage tpa:tpa temp.menu_record
