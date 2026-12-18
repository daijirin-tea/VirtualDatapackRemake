execute if data storage vdp_remake: w.data{letter:" "} run scoreboard players operation $vdp_remake vdp_remake.start_index = $vdp_remake vdp_remake.index
execute if data storage vdp_remake: w.data{letter:" "} run scoreboard players add $vdp_remake vdp_remake.start_index 1

execute if data storage vdp_remake: w.data{letter:"\t"} run scoreboard players operation $vdp_remake vdp_remake.start_index = $vdp_remake vdp_remake.index
execute if data storage vdp_remake: w.data{letter:"\t"} run scoreboard players add $vdp_remake vdp_remake.start_index 1

execute unless data storage vdp_remake: w.data{letter:" "} unless data storage vdp_remake: w.data{letter:"\t"} run scoreboard players set $vdp_remake vdp_remake.line_start 0
