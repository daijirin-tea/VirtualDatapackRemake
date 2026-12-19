# 親を先に処理し、子のパスを待ち行列の末尾に追加する
data modify storage mc_fs: ui.walk.key.path set from storage mc_fs: ui.walk.pending[0]
data modify storage mc_fs: ui.walk.filter.parent set from storage mc_fs: ui.walk.pending[0]
data modify storage mc_fs: ui.walk.visited prepend from storage mc_fs: ui.walk.pending[0]
data remove storage mc_fs: ui.walk.pending[0]
function mc_fs:ui/clipboard/item with storage mc_fs: ui.walk
execute if data storage mc_fs: ui.walk.pending[0] run return run function mc_fs:ui/clipboard/each
