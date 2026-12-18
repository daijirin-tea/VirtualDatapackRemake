data modify storage vdp_remake: util set value {input:["datapacks/"]}
data modify storage vdp_remake: util.input append from storage vdp_remake: w.data.datapack.name
data modify storage vdp_remake: util.input append from storage vdp_remake: w.data.datapack.extension
data modify storage vdp_remake: util.input append value " はパックではないため無視しました"
data modify storage nbt_util: frames append from storage vdp_remake: util
function nbt_util:string/join/main
data modify storage vdp_remake: util set from storage nbt_util: frames[-1]
data remove storage nbt_util: frames[-1]
data modify storage vdp_remake: w.data.output.logs append from storage vdp_remake: util.output
