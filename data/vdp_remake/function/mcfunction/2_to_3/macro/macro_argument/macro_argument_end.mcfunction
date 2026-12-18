$data modify storage vdp_remake: w.data.line_part set string storage vdp_remake: w.data.line $(start_index) $(index)
execute if data storage vdp_remake: w.data{line_part:""} run return run scoreboard players set $vdp_remake vdp_remake.error 1

data modify storage vdp_remake: w.data.line_output_item set value {}
data modify storage vdp_remake: w.data.line_output_item.name set from storage vdp_remake: w.data.line_part
data modify storage vdp_remake: w.data.line_output append from storage vdp_remake: w.data.line_output_item

scoreboard players operation $vdp_remake vdp_remake.start_index = $vdp_remake vdp_remake.index
scoreboard players add $vdp_remake vdp_remake.start_index 1
