data remove storage vdp_remake: w.data.letter
execute store success score $vdp_remake vdp_remake.success run data modify storage vdp_remake: w.data.letter set string storage vdp_remake: w.data.line_copy 0 1
execute if score $vdp_remake vdp_remake.success matches 0 run return 1
data modify storage vdp_remake: w.data.line_copy set string storage vdp_remake: w.data.line_copy 1
scoreboard players add $vdp_remake vdp_remake.index 1

data remove storage vdp_remake: w.data.next_letter
data modify storage vdp_remake: w.data.next_letter set string storage vdp_remake: w.data.line_copy 0 1

execute if data storage vdp_remake: w.data{letter:"$",next_letter:"("} store result storage vdp_remake: w.data.start_index int 1 run scoreboard players get $vdp_remake vdp_remake.start_index
execute if data storage vdp_remake: w.data{letter:"$",next_letter:"("} store result storage vdp_remake: w.data.index int 1 run scoreboard players get $vdp_remake vdp_remake.index
execute if data storage vdp_remake: w.data{letter:"$",next_letter:"("} run function vdp_remake:mcfunction/2_to_3/macro/macro_argument with storage vdp_remake: w.data

execute if score $vdp_remake vdp_remake.error matches 0 run function vdp_remake:mcfunction/2_to_3/macro/each
