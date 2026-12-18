scoreboard players set $vdp_remake vdp_remake.macro_argument_exist 1

$data modify storage vdp_remake: w.data.line_part set string storage vdp_remake: w.data.line $(start_index) $(index)
execute unless data storage vdp_remake: w.data{line_part:""} run data modify storage vdp_remake: w.data.line_output append from storage vdp_remake: w.data.line_part

data modify storage vdp_remake: w.data.line_copy set string storage vdp_remake: w.data.line_copy 1
scoreboard players add $vdp_remake vdp_remake.index 1
scoreboard players operation $vdp_remake vdp_remake.start_index = $vdp_remake vdp_remake.index
scoreboard players add $vdp_remake vdp_remake.start_index 1

function vdp_remake:mcfunction/2_to_3/macro/macro_argument/each
