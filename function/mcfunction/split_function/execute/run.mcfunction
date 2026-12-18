function vdp_remake:__frame__/store
data modify storage vdp_remake: temporary set from storage vdp_remake: w
data modify storage vdp_remake: w set value {}
data modify storage vdp_remake: w.input set from storage vdp_remake: temporary.data.split_result[0].left
data modify storage vdp_remake: frames append from storage vdp_remake: w
function vdp_remake:mcfunction/split_function/main
data remove storage vdp_remake: frames[-1]
data modify storage vdp_remake: temporary set from storage vdp_remake: w
function vdp_remake:__frame__/load
data modify storage vdp_remake: w.data.child_output set from storage vdp_remake: temporary.output

data modify storage vdp_remake: w.data.child_output_first set from storage vdp_remake: w.data.child_output[0]

data modify storage vdp_remake: util set value {}
data modify storage vdp_remake: util.input set from storage vdp_remake: w.data.output_item_list
data modify storage vdp_remake: util.input append value "run "
execute unless data storage vdp_remake: w.data.child_output_first{} run data modify storage vdp_remake: util.input append from storage vdp_remake: w.data.child_output_first
execute unless data storage vdp_remake: w.data.child_output_first{} run data remove storage vdp_remake: w.data.child_output[0]
data modify storage nbt_util: frames append from storage vdp_remake: util
function nbt_util:string/join/main
data modify storage vdp_remake: util set from storage nbt_util: frames[-1]
data remove storage nbt_util: frames[-1]
data modify storage vdp_remake: w.data.output_item set from storage vdp_remake: util.output

data modify storage vdp_remake: w.data.output_list append from storage vdp_remake: w.data.output_item
execute if data storage vdp_remake: w.data.child_output[0] run function vdp_remake:mcfunction/split_function/execute/run_each

data modify storage vdp_remake: w.data.output set from storage vdp_remake: w.data.output_list
