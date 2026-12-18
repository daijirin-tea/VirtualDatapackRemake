data modify storage vdp_remake: w.data.output_list append from storage vdp_remake: w.data.child_output[0]
data remove storage vdp_remake: w.data.child_output[0]

execute if data storage vdp_remake: w.data.child_output[0] run function vdp_remake:mcfunction/split_function/execute/run_each
