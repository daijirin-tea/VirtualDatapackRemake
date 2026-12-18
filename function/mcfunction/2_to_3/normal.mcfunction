scoreboard players set $vdp_remake vdp_remake.success 0
function vdp_remake:mcfunction/2_to_3/normal_syntax_check with storage vdp_remake: w.data
execute if score $vdp_remake vdp_remake.success matches 0 run return run scoreboard players set $vdp_remake vdp_remake.error 1

data modify storage vdp_remake: w.data.output_item set value {type:"normal"}
data modify storage vdp_remake: w.data.output_item.value set from storage vdp_remake: w.data.line
data modify storage vdp_remake: w.data.output_list append from storage vdp_remake: w.data.output_item

execute if score $vdp_remake vdp_remake.error matches 0 run function vdp_remake:mcfunction/2_to_3/each
