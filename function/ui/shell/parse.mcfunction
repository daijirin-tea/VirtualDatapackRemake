$data modify storage mc_fs: ui.request.bundle set value $(raw)
execute unless data storage mc_fs: ui.request.bundle.items[0] run return run title @s actionbar {text:"転送データが空です",color:"red"}
function mc_fs:ui/clipboard/paste/main
