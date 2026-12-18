data modify storage mc_fs: w.data.row set value {kind:"file"}
data modify storage mc_fs: w.data.row.key.path set from storage mc_fs: w.data.pending[0]
data remove storage mc_fs: w.data.pending[0]
function mc_fs:ui/tree/label with storage mc_fs: w.data
function mc_fs:ui/tree/kind with storage mc_fs: w.data.row
data modify storage mc_fs: w.output append from storage mc_fs: w.data.row

# 子の処理が終わってから、同じ階層の次の項目へ進む
execute if data storage mc_fs: w.data.row{opened:1b} run function mc_fs:ui/tree/descend
execute if data storage mc_fs: w.data.pending[0] run return run function mc_fs:ui/tree/each
