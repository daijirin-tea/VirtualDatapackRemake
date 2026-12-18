$data modify storage vdp_remake: w.data.path set string storage vdp_remake: w.data.input_content $(start_index) $(index)

data modify storage vdp_remake: w.data.input_content_copy_head set string storage vdp_remake: w.data.input_content_copy 0 5
execute if data storage vdp_remake: w.data{input_content_copy_head:"with "} run return run data modify storage vdp_remake: w.data.arguments_path set string storage vdp_remake: w.data.input_content_copy 5
data modify storage vdp_remake: w.data.arguments_compound set from storage vdp_remake: w.data.input_content_copy
