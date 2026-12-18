# 未処理の兄弟、罫線、ここまでの行を親フレームに退避する
data modify storage mc_fs: w.data.child.parent set from storage mc_fs: w.data.row.key.path
function mc_fs:__frame__/store
data modify storage mc_fs: frames append value {}
data modify storage mc_fs: frames[-1].input set from storage mc_fs: frames[-2].data.child
function mc_fs:ui/tree/main

# 子の結果を親の末尾に連結し、親の作業領域を復元する
data modify storage mc_fs: frames[-2].output append from storage mc_fs: frames[-1].output[]
data remove storage mc_fs: frames[-1]
function mc_fs:__frame__/load
