data remove storage vdp_remake: w.data.value
execute store success score $vdp_remake vdp_remake.success run data modify storage vdp_remake: w.data.value set from storage vdp_remake: w.data.line_value_copy[0]
execute if score $vdp_remake vdp_remake.success matches 0 run return 1
data remove storage vdp_remake: w.data.line_value_copy[0]

execute unless data storage vdp_remake: w.data.value{} run data modify storage vdp_remake: w.data.line_list append from storage vdp_remake: w.data.value
execute unless data storage vdp_remake: w.data.value{} run return run function vdp_remake:execute_with_context/macro_each

data remove storage vdp_remake: w.data.to_assign
function vdp_remake:execute_with_context/get_to_assign with storage vdp_remake: w.data.value
execute unless data storage vdp_remake: w.data.to_assign run return run scoreboard players set $vdp_remake vdp_remake.continue 0

function vdp_remake:execute_with_context/set_to_assign_string

data modify storage vdp_remake: w.data.line_list append from storage vdp_remake: w.data.to_assign_string

function vdp_remake:execute_with_context/macro_each
