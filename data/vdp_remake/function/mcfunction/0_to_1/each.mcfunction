data remove storage vdp_remake: w.data.letter
execute store success score $vdp_remake vdp_remake.success run data modify storage vdp_remake: w.data.letter set string storage vdp_remake: w.data.input_copy 0 1
execute if score $vdp_remake vdp_remake.success matches 0 run return 1
data modify storage vdp_remake: w.data.input_copy set string storage vdp_remake: w.data.input_copy 1
scoreboard players add $vdp_remake vdp_remake.index 1

execute if data storage vdp_remake: w.data{letter:"\r"} run return run function vdp_remake:mcfunction/0_to_1/line_break
execute if data storage vdp_remake: w.data{letter:"\n"} run return run function vdp_remake:mcfunction/0_to_1/line_break

execute unless data storage vdp_remake: w.data.letter run return 1

execute if score $vdp_remake vdp_remake.line_start matches 1 run function vdp_remake:mcfunction/0_to_1/line_start

execute if score $vdp_remake vdp_remake.line_start matches 0 unless data storage vdp_remake: w.data{letter:" "} unless data storage vdp_remake: w.data{letter:"\t"} run scoreboard players operation $vdp_remake vdp_remake.end_index = $vdp_remake vdp_remake.index
execute if score $vdp_remake vdp_remake.line_start matches 0 unless data storage vdp_remake: w.data{letter:" "} unless data storage vdp_remake: w.data{letter:"\t"} run scoreboard players add $vdp_remake vdp_remake.end_index 1
function vdp_remake:mcfunction/0_to_1/each
