data modify storage vdp_remake: w.data.next_letter set string storage vdp_remake: w.data.input_copy 0 1
execute if data storage vdp_remake: w.data{letter:"\r"} if data storage vdp_remake: w.data{next_letter:"\n"} run function vdp_remake:mcfunction/0_to_1/rn

execute store result storage vdp_remake: w.data.start_index int 1 run scoreboard players get $vdp_remake vdp_remake.start_index
execute store result storage vdp_remake: w.data.end_index int 1 run scoreboard players get $vdp_remake vdp_remake.end_index
function vdp_remake:mcfunction/0_to_1/lines_append with storage vdp_remake: w.data
scoreboard players set $vdp_remake vdp_remake.line_start 1
scoreboard players operation $vdp_remake vdp_remake.start_index = $vdp_remake vdp_remake.index
scoreboard players add $vdp_remake vdp_remake.start_index 1
scoreboard players operation $vdp_remake vdp_remake.end_index = $vdp_remake vdp_remake.index
scoreboard players add $vdp_remake vdp_remake.end_index 1

function vdp_remake:mcfunction/0_to_1/each
