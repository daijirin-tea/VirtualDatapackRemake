data remove storage vdp_remake: w.data.letter
execute store success score $vdp_remake vdp_remake.success run data modify storage vdp_remake: w.data.letter set string storage vdp_remake: w.data.input_content_copy 0 1
execute if score $vdp_remake vdp_remake.success matches 0 run return 1
data modify storage vdp_remake: w.data.input_content_copy set string storage vdp_remake: w.data.input_content_copy 1
scoreboard players add $vdp_remake vdp_remake.index 1

execute if score $vdp_remake vdp_remake.split_count matches 0 if data storage vdp_remake: w.data{letter:":"} run scoreboard players set $vdp_remake vdp_remake.common 1
execute if data storage vdp_remake: w.data{letter:" "} store result storage vdp_remake: w.data.start_index int 1 run scoreboard players get $vdp_remake vdp_remake.start_index
execute if data storage vdp_remake: w.data{letter:" "} store result storage vdp_remake: w.data.index int 1 run scoreboard players get $vdp_remake vdp_remake.index
execute if data storage vdp_remake: w.data{letter:" "} store result storage vdp_remake: w.data.index_plus_1 int 1 run scoreboard players add $vdp_remake vdp_remake.index 1
execute if data storage vdp_remake: w.data{letter:" "} run scoreboard players remove $vdp_remake vdp_remake.index 1
execute if data storage vdp_remake: w.data{letter:" "} run function vdp_remake:mcfunction/split_function/schedule_function/split_argument with storage vdp_remake: w.data
execute if data storage vdp_remake: w.data{letter:" "} if score $vdp_remake vdp_remake.split_count matches 2 run return 1

function vdp_remake:mcfunction/split_function/schedule_function/each
