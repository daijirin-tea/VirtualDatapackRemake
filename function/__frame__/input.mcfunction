# `frames[-1].input`のみを`w`に読み込む
data modify storage mc_fs: w set value {}
data modify storage mc_fs: w.input set from storage mc_fs: frames[-1].input