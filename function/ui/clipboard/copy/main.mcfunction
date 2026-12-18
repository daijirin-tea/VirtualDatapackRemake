#> mc_fs:ui/clipboard/copy/main
#
# 選択した項目と子孫を相対パス付きで記録します。
#
# @input storage mc_fs: ui.view: Session
# @output storage mc_fs: ui.view.clip: Clipboard

execute unless data storage mc_fs: ui.view.parent run return 0
data modify storage mc_fs: ui.snapshot set value {items:[]}
data modify storage mc_fs: ui.walk set value {pending:[],visited:[],offset:0}
data modify storage mc_fs: ui.walk.pending append from storage mc_fs: ui.view.key.path
execute store result storage mc_fs: ui.walk.offset int 1 run data get storage mc_fs: ui.view.parent
execute unless data storage mc_fs: ui.view{parent:""} run data modify storage mc_fs: ui.walk.offset set compute default integer {type:"add",inputs:[{type:"storage",storage:"mc_fs:",path:"ui.walk.offset"},1]}
function mc_fs:ui/clipboard/each
execute unless data storage mc_fs: ui.snapshot.items[0] run return run function mc_fs:ui/show
data modify storage mc_fs: ui.snapshot.name set from storage mc_fs: ui.snapshot.items[0].path
execute if data storage mc_fs: ui.request{op:"delete"} run return run function mc_fs:ui/remove/main
execute if data storage mc_fs: ui.request{op:"export"} run return run function mc_fs:ui/shell/export/main
data modify storage mc_fs: ui.view.clip set from storage mc_fs: ui.snapshot
title @s actionbar {text:"コピーしました",color:"green"}
function mc_fs:ui/show
