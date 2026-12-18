$data modify storage vdp_remake: w.data.line_part set string storage vdp_remake: w.data.line $(start_index)
execute unless data storage vdp_remake: w.data{line_part:""} run data modify storage vdp_remake: w.data.line_output append from storage vdp_remake: w.data.line_part
