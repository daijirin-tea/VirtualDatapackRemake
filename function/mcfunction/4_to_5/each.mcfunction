data remove storage vdp_remake: w.data.line
execute store success score $vdp_remake vdp_remake.success run data modify storage vdp_remake: w.data.line set from storage vdp_remake: w.data.input_copy[0]
execute if score $vdp_remake vdp_remake.success matches 0 run return 1
data remove storage vdp_remake: w.data.input_copy[0]

execute if data storage vdp_remake: w.data.line{type:"macro"} run data modify storage vdp_remake: w.data.output_list append from storage vdp_remake: w.data.line
execute if data storage vdp_remake: w.data.line{type:"macro"} run return run function vdp_remake:mcfunction/4_to_5/each

data modify storage vdp_remake: w.data.new_line set value {type:"normal",can_execute_after_return:0b}
execute if data storage vdp_remake: w.data.line{type:"normal",function:0b} run data modify storage vdp_remake: w.data.new_line.value set from storage vdp_remake: w.data.line.value
execute if data storage vdp_remake: w.data.line{type:"normal",function:0b} run data modify storage vdp_remake: w.data.output_list append from storage vdp_remake: w.data.new_line
execute if data storage vdp_remake: w.data.line{type:"normal",function:0b} run return run function vdp_remake:mcfunction/4_to_5/each

function vdp_remake:__frame__/store
data modify storage vdp_remake: temporary set from storage vdp_remake: w
data modify storage vdp_remake: w set value {}
data modify storage vdp_remake: w.input set from storage vdp_remake: temporary.data.line.value
data modify storage vdp_remake: frames append from storage vdp_remake: w
function vdp_remake:mcfunction/insert_function/main
data remove storage vdp_remake: frames[-1]
data modify storage vdp_remake: temporary set from storage vdp_remake: w
function vdp_remake:__frame__/load

data modify storage vdp_remake: w.data.output_list append from storage vdp_remake: temporary.output[0]
data modify storage vdp_remake: w.data.output_list append from storage vdp_remake: temporary.output[1]
data modify storage vdp_remake: w.data.output_list append from storage vdp_remake: temporary.output[2]

function vdp_remake:mcfunction/4_to_5/each
