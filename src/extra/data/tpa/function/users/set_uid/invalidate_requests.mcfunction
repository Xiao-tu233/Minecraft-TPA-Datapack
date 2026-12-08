# Drop only requests involving the two changed UIDs. Cached buttons are rebuilt
# from live scores on the next menu open.
scoreboard players reset #direction tpa.variables
scoreboard players reset #recver tpa.variables
scoreboard players operation #reqer tpa.variables = #users.move.from tpa.variables
function tpa:requests/pop
scoreboard players operation #reqer tpa.variables = #users.move.to tpa.variables
function tpa:requests/pop
scoreboard players reset #reqer tpa.variables
scoreboard players operation #recver tpa.variables = #users.move.from tpa.variables
function tpa:requests/pop
scoreboard players operation #recver tpa.variables = #users.move.to tpa.variables
function tpa:requests/pop
data modify storage tpa:tpa request_menu.menus set value []
data modify storage tpa:tpa request_selector set value {req:[],recv:[]}
