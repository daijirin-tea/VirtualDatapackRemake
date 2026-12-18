data remove storage vdp_remake: w.data.letter
execute store result score $vdp_remake vdp_remake.success run data modify storage vdp_remake: w.data.letter set string storage vdp_remake: w.data.path_copy 0 1
execute if score $vdp_remake vdp_remake.success matches 0 run return 1
data modify storage vdp_remake: w.data.path_copy set string storage vdp_remake: w.data.path_copy 1

execute if data storage vdp_remake: w.data{letter:":"} run return run scoreboard players set $vdp_remake vdp_remake.common 1

function vdp_remake:mcfunction/split_function/execute/if_unless_function_colon
