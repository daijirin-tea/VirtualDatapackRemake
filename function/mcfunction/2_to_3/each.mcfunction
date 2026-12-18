data remove storage vdp_remake: w.data.line
execute store success score $vdp_remake vdp_remake.success run data modify storage vdp_remake: w.data.line set from storage vdp_remake: w.data.input_copy[0]
execute if score $vdp_remake vdp_remake.success matches 0 run return 1
data remove storage vdp_remake: w.data.input_copy[0]

data modify storage vdp_remake: w.data.line_copy set from storage vdp_remake: w.data.line
execute if data storage vdp_remake: w.data{line_copy:""} run return run function vdp_remake:mcfunction/2_to_3/each

data modify storage vdp_remake: w.data.initial_letter set string storage vdp_remake: w.data.line_copy 0 1
execute if data storage vdp_remake: w.data{initial_letter:"#"} run return run function vdp_remake:mcfunction/2_to_3/each
execute if data storage vdp_remake: w.data{initial_letter:"$"} run return run function vdp_remake:mcfunction/2_to_3/macro
function vdp_remake:mcfunction/2_to_3/normal
