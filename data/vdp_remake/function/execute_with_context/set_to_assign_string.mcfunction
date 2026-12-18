data remove storage vdp_remake: w.data.to_assign_string
execute store success score $vdp_remake vdp_remake.success run data modify storage vdp_remake: w.data.to_assign_string set string storage vdp_remake: w.data.to_assign
execute if score $vdp_remake vdp_remake.success matches 0 run return run function vdp_remake:execute_with_context/set_to_assign_string/stringify

execute store success score $vdp_remake vdp_remake.success run data modify storage vdp_remake: w.data.to_assign_string set from storage vdp_remake: w.data.to_assign
execute if score $vdp_remake vdp_remake.success matches 0 run return 1

function vdp_remake:execute_with_context/set_to_assign_string/number with storage vdp_remake: w.data
