scoreboard players set $vdp_remake vdp_remake.continue 0
data modify storage vdp_remake: w.data.message append from storage vdp_remake: w.data.value.id
data modify storage vdp_remake: w.data.message append value " (参照元 "
data modify storage vdp_remake: w.data.message append from storage vdp_remake: w.data.value.from
data modify storage vdp_remake: w.data.message append value ")"
data modify storage vdp_remake: w.data.message append value ", "
