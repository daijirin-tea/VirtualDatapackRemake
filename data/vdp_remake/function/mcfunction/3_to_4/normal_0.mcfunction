data modify storage vdp_remake: w.data.output_item set value {type:"normal",function:0b}
data modify storage vdp_remake: w.data.output_item.value set from storage vdp_remake: w.data.split_line[0]

data modify storage vdp_remake: w.data.output_list append from storage vdp_remake: w.data.output_item
