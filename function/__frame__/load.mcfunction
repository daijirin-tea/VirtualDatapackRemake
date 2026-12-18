# すべてのデータを`frames[-1]`から読み込む
data modify storage vdp_remake: w set from storage vdp_remake: frames[-1]

execute store result score $vdp_remake vdp_remake.success run data get storage vdp_remake: w.scores[{objective:"vdp_remake.success"}].score