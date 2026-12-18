data modify storage vdp_remake: w.data.final_list set value []
scoreboard players set $vdp_remake vdp_remake.continue 0
function vdp_remake:execute_with_context/set_five_copy with storage vdp_remake: function_context[-1][0]
execute if score $vdp_remake vdp_remake.continue matches 0 run return run function vdp_remake:execute_with_context/return_fail

function vdp_remake:execute_with_context/each
execute if score $vdp_remake vdp_remake.continue matches 0 run return run function vdp_remake:execute_with_context/return_fail

function vdp_remake:execute_with_context/execute
