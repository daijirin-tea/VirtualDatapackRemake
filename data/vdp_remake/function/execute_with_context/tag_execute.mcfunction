scoreboard players reset $vdp_remake vdp_remake.out_of_frame_common

function vdp_remake:__frame__/store
execute store result score $vdp_remake vdp_remake.out_of_frame_common run function vdp_remake:execute_with_context/main
function vdp_remake:__frame__/load

execute if score $vdp_remake vdp_remake.out_of_frame_common matches -2147483648..2147483647 run scoreboard players operation $vdp_remake vdp_remake.result += $vdp_remake vdp_remake.out_of_frame_common
execute if score $vdp_remake vdp_remake.out_of_frame_common matches -2147483648..2147483647 run scoreboard players set $vdp_remake vdp_remake.mode 1

execute if data storage vdp_remake: function_context[-1][0] run function vdp_remake:execute_with_context/tag_execute
