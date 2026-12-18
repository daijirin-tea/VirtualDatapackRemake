# `w.output`のみを`frames[-1]`に読み込む
data modify storage vdp_remake: frames[-1].output set from storage vdp_remake: w.output
data modify storage vdp_remake: w set value {}