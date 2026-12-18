data remove storage vdp_remake: w.data.next_final_line
data remove storage vdp_remake: w.data.final_line
execute store success score $vdp_remake vdp_remake.success run data modify storage vdp_remake: w.data.final_line set from storage vdp_remake: w.data.final_list[0]
execute if score $vdp_remake vdp_remake.success matches 0 run return run function vdp_remake:execute_with_context/return
data remove storage vdp_remake: w.data.final_list[0]
data modify storage vdp_remake: w.data.next_final_line set from storage vdp_remake: w.data.final_list[0]

scoreboard players set $vdp_remake vdp_remake.common 0
scoreboard players reset $vdp_remake vdp_remake.success
scoreboard players reset $vdp_remake vdp_remake.result

function vdp_remake:__frame__/store
execute store success score $vdp_remake vdp_remake.out_of_frame_success store result score $vdp_remake vdp_remake.out_of_frame_result run function vdp_remake:execute_with_context/execute_line with storage vdp_remake: w.data.final_line
function vdp_remake:__frame__/load

scoreboard players operation $vdp_remake vdp_remake.success = $vdp_remake vdp_remake.out_of_frame_success
scoreboard players operation $vdp_remake vdp_remake.result = $vdp_remake vdp_remake.out_of_frame_result

scoreboard players reset $vdp_remake vdp_remake.out_of_frame_success
scoreboard players reset $vdp_remake vdp_remake.out_of_frame_result

function vdp_remake:__frame__/store
execute if score $vdp_remake vdp_remake.common matches 0 if data storage vdp_remake: w.data.next_final_line{can_execute_after_return:1b} run function vdp_remake:execute_with_context/execute_line_after_return with storage vdp_remake: w.data.next_final_line
function vdp_remake:__frame__/load

execute if score $vdp_remake vdp_remake.common matches 0 run return run function vdp_remake:execute_with_context/return_score

return run function vdp_remake:execute_with_context/execute
