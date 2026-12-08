# Only invoked when there is input; one mailbox write can stage at most one draft.
execute as @a if score @s tpa.uid = #users.input_owner tpa.variables run function tpa:users/edit/receive
data remove storage tpa:tpa temp.users_mailbox
