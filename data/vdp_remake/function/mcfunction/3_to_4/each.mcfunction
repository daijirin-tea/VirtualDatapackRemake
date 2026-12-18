data remove storage vdp_remake: w.data.line
execute store success score $vdp_remake vdp_remake.success run data modify storage vdp_remake: w.data.line set from storage vdp_remake: w.data.input_copy[0]
execute if score $vdp_remake vdp_remake.success matches 0 run return 1
data remove storage vdp_remake: w.data.input_copy[0]

execute if data storage vdp_remake: w.data.line{type:"normal"} run function vdp_remake:mcfunction/3_to_4/normal
execute if data storage vdp_remake: w.data.line{type:"macro"} run function vdp_remake:mcfunction/3_to_4/macro

function vdp_remake:mcfunction/3_to_4/each
