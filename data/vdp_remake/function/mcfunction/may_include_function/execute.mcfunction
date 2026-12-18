data modify storage vdp_remake: w.data.input_content set string storage vdp_remake: w.data.input 7
execute if data storage vdp_remake: w.data{input_content:""} run return run function vdp_remake:mcfunction/may_include_function/return_1

data modify storage vdp_remake: w.data.input_content set string storage vdp_remake: w.data.input_content 1

function vdp_remake:__frame__/store
data modify storage vdp_remake: temporary set from storage vdp_remake: w
data modify storage vdp_remake: w set value {}
data modify storage vdp_remake: w.input set from storage vdp_remake: temporary.data.input_content
data modify storage vdp_remake: frames append from storage vdp_remake: w
function vdp_remake:mcfunction/split_arguments/main
data remove storage vdp_remake: frames[-1]
data modify storage vdp_remake: temporary set from storage vdp_remake: w
function vdp_remake:__frame__/load
data modify storage vdp_remake: w.data.split_result set from storage vdp_remake: temporary.output

scoreboard players set $vdp_remake vdp_remake.continue 1
function vdp_remake:mcfunction/may_include_function/execute/each

execute if score $vdp_remake vdp_remake.continue matches 1 run data modify storage vdp_remake: w.data.output set value 1b

data modify storage vdp_remake: w.output set from storage vdp_remake: w.data.output
function vdp_remake:__frame__/output
function vdp_remake:reset_score
