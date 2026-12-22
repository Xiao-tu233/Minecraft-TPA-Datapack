# Parent function: tpa:users/set_name

function tpa:users/page/get

# #users.page.offset = (#users.page.result) *5
scoreboard players operation #users.page.offset tpa.variables = #users.page.result tpa.variables
scoreboard players remove #users.page.offset tpa.variables 1
scoreboard players operation #users.page.offset tpa.variables *= #5 tpa.variables

scoreboard players operation #users.index tpa.variables = #users.set_name.slot tpa.variables
scoreboard players add #users.index tpa.variables 1
scoreboard players operation #users.index tpa.variables += #users.page.offset tpa.variables