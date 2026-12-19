# `w.output`のみを`frames[-1]`に読み込む
data modify storage mc_fs: frames[-1].output set from storage mc_fs: w.output
data modify storage mc_fs: w set value {}