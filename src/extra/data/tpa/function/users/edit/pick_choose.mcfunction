function tpa:load_lang
function tpa:users/ui/read
execute if data storage tpa:tpa temp.users_ui.edit{action:7} unless data storage tpa:tpa temp.users_ui.edit.draft run function tpa:users/edit/pick_preview
