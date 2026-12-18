data modify storage vdp_remake: w.data.line_list append value "data remove storage vdp_remake: schedules[{path:\""
data modify storage vdp_remake: w.data.line_list append from storage vdp_remake: w.data.line_value_item.path
data modify storage vdp_remake: w.data.line_list append value "\"}]"
