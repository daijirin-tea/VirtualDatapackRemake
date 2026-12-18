data remove storage vdp_remake: w.data.line
execute store success score $vdp_remake vdp_remake.success run data modify storage vdp_remake: w.data.line set from storage vdp_remake: w.data.input_copy[0]
execute if score $vdp_remake vdp_remake.success matches 0 run return 1
data remove storage vdp_remake: w.data.input_copy[0]

data modify storage vdp_remake: w.data.line_end set string storage vdp_remake: w.data.line -1
execute if data storage vdp_remake: w.data{line_end:"\\"} run function vdp_remake:mcfunction/1_to_2/ends_with_back_slash

data modify storage vdp_remake: w.data.output_list append from storage vdp_remake: w.data.line

execute if score $vdp_remake vdp_remake.error matches 0 run function vdp_remake:mcfunction/1_to_2/each
