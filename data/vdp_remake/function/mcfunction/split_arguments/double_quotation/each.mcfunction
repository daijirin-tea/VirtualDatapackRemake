data remove storage vdp_remake: w.data.letter
execute store success score $vdp_remake vdp_remake.success run data modify storage vdp_remake: w.data.letter set string storage vdp_remake: w.data.input_copy 0 1
execute if score $vdp_remake vdp_remake.success matches 0 run return 1
data modify storage vdp_remake: w.data.input_copy set string storage vdp_remake: w.data.input_copy 1
scoreboard players add $vdp_remake vdp_remake.index 1

execute if score $vdp_remake vdp_remake.escaped matches 0 if data storage vdp_remake: w.data{letter:"\""} run return 1

execute if score $vdp_remake vdp_remake.escaped matches 0 if data storage vdp_remake: w.data{letter:"\\"} run scoreboard players set $vdp_remake vdp_remake.escaped 1
execute if score $vdp_remake vdp_remake.escaped matches 0 if data storage vdp_remake: w.data{letter:"\\"} run return run function vdp_remake:mcfunction/split_arguments/double_quotation/each

scoreboard players set $vdp_remake vdp_remake.escaped 0
function vdp_remake:mcfunction/split_arguments/double_quotation/each
