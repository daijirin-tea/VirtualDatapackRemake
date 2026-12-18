data modify storage vdp_remake: util set value {}
data modify storage vdp_remake: util.input set from storage vdp_remake: w.data.output_item_list
data remove storage vdp_remake: util.input[-1]
data modify storage nbt_util: frames append from storage vdp_remake: util
function nbt_util:string/join/main
data modify storage vdp_remake: util set from storage nbt_util: frames[-1]
data remove storage nbt_util: frames[-1]
data modify storage vdp_remake: w.data.output_list append from storage vdp_remake: util.output

data modify storage vdp_remake: w.data.output set from storage vdp_remake: w.data.output_list
