# `frames[-1].input`のみを`w`に読み込む
data modify storage vdp_remake: w set value {}
data modify storage vdp_remake: w.input set from storage vdp_remake: frames[-1].input