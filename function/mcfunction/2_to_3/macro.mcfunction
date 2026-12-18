data modify storage vdp_remake: w.data.line_output set value []
data modify storage vdp_remake: w.data.line_copy set string storage vdp_remake: w.data.line_copy 1
scoreboard players set $vdp_remake vdp_remake.start_index 1
scoreboard players set $vdp_remake vdp_remake.index 0
scoreboard players set $vdp_remake vdp_remake.macro_argument_exist 0
function vdp_remake:mcfunction/2_to_3/macro/each
execute if score $vdp_remake vdp_remake.error matches 1 run return run scoreboard players set $vdp_remake vdp_remake.error 1

execute store result storage vdp_remake: w.data.start_index int 1 run scoreboard players get $vdp_remake vdp_remake.start_index
execute store result storage vdp_remake: w.data.index int 1 run scoreboard players get $vdp_remake vdp_remake.index
function vdp_remake:mcfunction/2_to_3/macro/append with storage vdp_remake: w.data

execute if score $vdp_remake vdp_remake.macro_argument_exist matches 0 run return run scoreboard players set $vdp_remake vdp_remake.error 1

data modify storage vdp_remake: w.data.output_item set value {type:"macro"}
data modify storage vdp_remake: w.data.output_item.value set from storage vdp_remake: w.data.line_output
data modify storage vdp_remake: w.data.output_list append from storage vdp_remake: w.data.output_item

execute if score $vdp_remake vdp_remake.error matches 0 run function vdp_remake:mcfunction/2_to_3/each
