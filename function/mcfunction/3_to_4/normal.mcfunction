function vdp_remake:__frame__/store
data modify storage vdp_remake: temporary set from storage vdp_remake: w
data modify storage vdp_remake: w set value {}
data modify storage vdp_remake: w.input set from storage vdp_remake: temporary.data.line.value
data modify storage vdp_remake: frames append from storage vdp_remake: w
function vdp_remake:mcfunction/split_function/main
data remove storage vdp_remake: frames[-1]
data modify storage vdp_remake: temporary set from storage vdp_remake: w
function vdp_remake:__frame__/load

data modify storage vdp_remake: w.data.split_line set from storage vdp_remake: temporary.output
data modify storage vdp_remake: w.data.split_line_first set from storage vdp_remake: w.data.split_line[0]

execute unless data storage vdp_remake: w.data.split_line[1] unless data storage vdp_remake: w.data.split_line_first{} run return run function vdp_remake:mcfunction/3_to_4/normal_0


data modify storage vdp_remake: w.data.output_item set value {type:"normal",function:1b}
data modify storage vdp_remake: w.data.output_item.value set from storage vdp_remake: w.data.split_line

data modify storage vdp_remake: w.data.output_list append from storage vdp_remake: w.data.output_item
