data remove storage vdp_remake: w.data.output[0]

data modify storage vdp_remake: util set value {input:[]}
data modify storage vdp_remake: util.input append value "return run "
data modify storage vdp_remake: util.input append from storage vdp_remake: w.data.output_first
data modify storage nbt_util: frames append from storage vdp_remake: util
function nbt_util:string/join/main
data modify storage vdp_remake: util set from storage nbt_util: frames[-1]
data remove storage nbt_util: frames[-1]
data modify storage vdp_remake: w.data.output_first set from storage vdp_remake: util.output

data modify storage vdp_remake: w.data.output prepend from storage vdp_remake: w.data.output_first

data modify storage vdp_remake: w.output set from storage vdp_remake: w.data.output
function vdp_remake:__frame__/output
function vdp_remake:reset_score
