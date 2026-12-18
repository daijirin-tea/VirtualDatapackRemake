execute unless data storage vdp_remake: w.data.output.error run data modify storage vdp_remake: w.data.output set value {error:0b,value:{type:"boolean",value:1b},nbt:1b}

data modify storage vdp_remake: w.data.left_part set string storage vdp_remake: w.data.input_trimmed 4
execute if score $vdp_remake vdp_remake.mode matches 0 unless data storage vdp_remake: w.data{left_part:""} run data remove storage vdp_remake: w.data.output
execute if score $vdp_remake vdp_remake.mode matches 0 unless data storage vdp_remake: w.data{left_part:""} run return run function vdp_remake:json/parse/return_error
execute if score $vdp_remake vdp_remake.mode matches 1 run data modify storage vdp_remake: w.data.output.left_part set from storage vdp_remake: w.data.left_part

data modify storage vdp_remake: w.output set from storage vdp_remake: w.data.output
function vdp_remake:__frame__/output
function vdp_remake:reset_score
