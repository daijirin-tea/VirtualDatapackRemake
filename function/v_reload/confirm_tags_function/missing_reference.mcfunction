# 任意の参照先がない場合は、この要素だけを読み飛ばす
execute if data storage vdp_remake: w.data.value{required:0b} run return 0
scoreboard players set $vdp_remake vdp_remake.continue 0
data modify storage vdp_remake: w.data.message append from storage vdp_remake: w.data.value.id
data modify storage vdp_remake: w.data.message append value " (参照元 "
data modify storage vdp_remake: w.data.message append from storage vdp_remake: w.data.value.from
data modify storage vdp_remake: w.data.message append value ")"
data modify storage vdp_remake: w.data.message append value ", "
