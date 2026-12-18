$execute unless data storage vdp_remake: w.data.output.error run data modify storage vdp_remake: w.data.output set value {error:0b,value:{type:"number",value:$(input_value_part)d},nbt:$(input_value_part)d}
data modify storage vdp_remake: w.data.output.left_part set from storage vdp_remake: w.data.input_left_part

data modify storage vdp_remake: w.output set from storage vdp_remake: w.data.output
function vdp_remake:__frame__/output
function vdp_remake:reset_score

return 1
