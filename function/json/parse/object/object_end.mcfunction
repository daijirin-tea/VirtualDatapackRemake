execute if score $vdp_remake vdp_remake.mode matches 0 unless data storage vdp_remake: w.data{input_copy:""} run data modify storage vdp_remake: w.data.output set value {error:1b,message:"配列の解析に失敗しました"}
execute if score $vdp_remake vdp_remake.mode matches 0 unless data storage vdp_remake: w.data{input_copy:""} run return run function vdp_remake:json/parse/return_error

data modify storage vdp_remake: w.data.output set value {error:0b,value:{type:"object"}}
data modify storage vdp_remake: w.data.output.value.value set from storage vdp_remake: w.data.output_list
data modify storage vdp_remake: w.data.output.nbt set from storage vdp_remake: w.data.nbt
execute if score $vdp_remake vdp_remake.mode matches 1 run data modify storage vdp_remake: w.data.output.left_part set from storage vdp_remake: w.data.input_copy

data modify storage vdp_remake: w.output set from storage vdp_remake: w.data.output
function vdp_remake:__frame__/output
function vdp_remake:reset_score
