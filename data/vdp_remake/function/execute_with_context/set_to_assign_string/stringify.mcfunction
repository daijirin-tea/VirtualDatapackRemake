data modify storage vdp_remake: util set value {}
data modify storage vdp_remake: util.input set from storage vdp_remake: w.data.to_assign
data modify storage nbt_util: frames append from storage vdp_remake: util
function nbt_util:stringify/main
data modify storage vdp_remake: util set from storage nbt_util: frames[-1]
data remove storage nbt_util: frames[-1]

data modify storage vdp_remake: w.data.to_assign_string set from storage vdp_remake: util.output
