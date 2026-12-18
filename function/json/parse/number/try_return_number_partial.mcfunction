scoreboard players reset $vdp_remake vdp_remake.success
execute store success score $vdp_remake vdp_remake.success run function vdp_remake:json/parse/number/return_number_partial with storage vdp_remake: w.data
execute if score $vdp_remake vdp_remake.success matches 1 run return run scoreboard players reset $vdp_remake vdp_remake.success

data modify storage vdp_remake: w.data.output set value {error:0b,value:{type:"number"}}
data modify storage vdp_remake: w.data.output.left_part set from storage vdp_remake: w.data.input_left_part

data modify storage vdp_remake: w.data.letter set string storage vdp_remake: w.data.input_trimmed 0 1
execute if data storage vdp_remake: w.data{letter:"-"} run data modify storage vdp_remake: w.data.output.value.value set from storage vdp_remake: special_value.double.negative_infinity
execute unless data storage vdp_remake: w.data{letter:"-"} run data modify storage vdp_remake: w.data.output.value.value set from storage vdp_remake: special_value.double.infinity

data modify storage vdp_remake: w.output set from storage vdp_remake: w.data.output
function vdp_remake:__frame__/output
function vdp_remake:reset_score
