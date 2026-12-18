data modify storage vdp_remake: w.data.input_content set string storage vdp_remake: w.data.input 8
data modify storage vdp_remake: w.data.output set value 0b
execute if data storage vdp_remake: w.data{input_content:""} run data modify storage vdp_remake: w.data.output set value 1b
execute if data storage vdp_remake: w.data{input_content:" function"} run data modify storage vdp_remake: w.data.output set value 1b
execute if data storage vdp_remake: w.data{input_content:" clear"} run data modify storage vdp_remake: w.data.output set value 1b

data modify storage vdp_remake: w.output set from storage vdp_remake: w.data.output
function vdp_remake:__frame__/output
function vdp_remake:reset_score
