data modify storage mc_fs: ui.item set from storage mc_fs: ui.snapshot.items[0]
data remove storage mc_fs: ui.snapshot.items[0]
data modify storage mc_fs: ui.input set from storage mc_fs: ui.item.path
data modify storage mc_fs: ui.filename set value 1b
function mc_fs:ui/shell/escape/main
data remove storage mc_fs: ui.filename
execute if data storage mc_fs: ui.invalid run return 0
data modify storage mc_fs: ui.path set from storage mc_fs: ui.escaped

execute if data storage mc_fs: ui.item{kind:"file"} run function mc_fs:ui/shell/export/content
execute if data storage mc_fs: ui.invalid run return 0
execute if data storage mc_fs: ui.request{shell:"ps"} run function mc_fs:ui/shell/export/ps
execute if data storage mc_fs: ui.request{shell:"bash"} run function mc_fs:ui/shell/export/bash
execute if data storage mc_fs: ui.snapshot.items[0] run return run function mc_fs:ui/shell/export/each
