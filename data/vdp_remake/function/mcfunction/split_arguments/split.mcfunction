data modify storage vdp_remake: w.data.output_item set value {}
$data modify storage vdp_remake: w.data.output_item.argument set string storage vdp_remake: w.data.input $(start_index) $(index)
data modify storage vdp_remake: w.data.output_item.left set from storage vdp_remake: w.data.input_copy
data modify storage vdp_remake: w.data.output_list append from storage vdp_remake: w.data.output_item

scoreboard players operation $vdp_remake vdp_remake.start_index = $vdp_remake vdp_remake.index
scoreboard players add $vdp_remake vdp_remake.start_index 1
