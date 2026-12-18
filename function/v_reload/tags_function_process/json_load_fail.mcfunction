data modify storage vdp_remake: util set value {input:["読み込めないタグ一覧 "]}
data modify storage vdp_remake: util.input append string storage vdp_remake: w.data.path1 1
data modify storage vdp_remake: util.input append value " の参照元 "
data modify storage vdp_remake: util.input append from storage vdp_remake: w.data.path2
data modify storage vdp_remake: util.input append value " パック "
data modify storage vdp_remake: util.input append from storage vdp_remake: w.data.input.datapack_path
data modify storage nbt_util: frames append from storage vdp_remake: util
function nbt_util:string/join/main
data modify storage vdp_remake: util set from storage nbt_util: frames[-1]
data remove storage nbt_util: frames[-1]

data modify storage vdp_remake: w.data.output.logs append from storage vdp_remake: util.output
