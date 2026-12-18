data modify storage vdp_remake: w.data.line_value_first set from storage vdp_remake: w.data.line.value[0]

execute if data storage vdp_remake: w.data.line_value_first{} run data modify storage vdp_remake: w.data.output_item set value {type:"macro",function:1b}
execute if data storage vdp_remake: w.data.line_value_first{} run data modify storage vdp_remake: w.data.output_item.value set from storage vdp_remake: w.data.line.value
execute if data storage vdp_remake: w.data.line_value_first{} run return run data modify storage vdp_remake: w.data.output_list append from storage vdp_remake: w.data.output_item

function vdp_remake:__frame__/store
data modify storage vdp_remake: temporary set from storage vdp_remake: w
data modify storage vdp_remake: w set value {}
data modify storage vdp_remake: w.input set from storage vdp_remake: temporary.data.line.value[0]
data modify storage vdp_remake: frames append from storage vdp_remake: w
function vdp_remake:mcfunction/may_include_function/main
data remove storage vdp_remake: frames[-1]
data modify storage vdp_remake: temporary set from storage vdp_remake: w
function vdp_remake:__frame__/load

execute if data storage vdp_remake: temporary{output:1b} run data modify storage vdp_remake: w.data.output_item set value {type:"macro",function:1b}
execute if data storage vdp_remake: temporary{output:1b} run data modify storage vdp_remake: w.data.output_item.value set from storage vdp_remake: w.data.line.value
execute if data storage vdp_remake: temporary{output:1b} run return run data modify storage vdp_remake: w.data.output_list append from storage vdp_remake: w.data.output_item

data modify storage vdp_remake: w.data.output_item set value {type:"macro",function:0b}
data modify storage vdp_remake: w.data.output_item.value set from storage vdp_remake: w.data.line.value
data modify storage vdp_remake: w.data.output_list append from storage vdp_remake: w.data.output_item
