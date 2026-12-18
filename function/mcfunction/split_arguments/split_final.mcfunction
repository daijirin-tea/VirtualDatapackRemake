data modify storage vdp_remake: w.data.output_item set value {left:""}
$data modify storage vdp_remake: w.data.output_item.argument set string storage vdp_remake: w.data.input $(start_index)
data modify storage vdp_remake: w.data.output_list append from storage vdp_remake: w.data.output_item
