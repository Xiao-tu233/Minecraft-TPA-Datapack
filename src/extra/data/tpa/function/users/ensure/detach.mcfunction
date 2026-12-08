# The old number was explicitly vacated or now belongs to another UUID.
function tpa:users/ensure/conflict
scoreboard players reset @s tpa.uid
function tpa:users/ensure/allocate
