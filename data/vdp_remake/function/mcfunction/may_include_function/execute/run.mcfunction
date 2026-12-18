data modify storage vdp_remake: w.data.split_result_first_left set from storage vdp_remake: w.data.split_result[0].left

execute if data storage vdp_remake: w.data{split_result_first_left:""} run data modify storage vdp_remake: w.data.output set value 1b
execute if data storage vdp_remake: w.data{split_result_first_left:""} run scoreboard players set $vdp_remake vdp_remake.continue 0

scoreboard players set $vdp_remake vdp_remake.continue 0
function vdp_remake:__frame__/store
data modify storage vdp_remake: temporary set from storage vdp_remake: w
data modify storage vdp_remake: w set value {}
data modify storage vdp_remake: w.input set from storage vdp_remake: temporary.data.split_result_first_left
data modify storage vdp_remake: frames append from storage vdp_remake: w
function vdp_remake:mcfunction/may_include_function/main
data remove storage vdp_remake: frames[-1]
data modify storage vdp_remake: temporary set from storage vdp_remake: w
function vdp_remake:__frame__/load
data modify storage vdp_remake: w.data.output set from storage vdp_remake: temporary.output
