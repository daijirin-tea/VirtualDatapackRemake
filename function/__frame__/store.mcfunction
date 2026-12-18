# すべてのデータを`frames[-1]`に書き込む
execute store result storage vdp_remake: w.scores[{objective:"vdp_remake.success"}].score int 1 run scoreboard players get $vdp_remake vdp_remake.success

data modify storage vdp_remake: frames[-1] set from storage vdp_remake: w