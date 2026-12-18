scoreboard players add $vdp_remake vdp_remake.split_count 1
$data modify storage vdp_remake: w.data.arguments_list append string storage vdp_remake: w.data.input_content $(start_index) $(index)
$data modify storage vdp_remake: w.data.left_input_content set string storage vdp_remake: w.data.input_content $(index_plus_1)
scoreboard players operation $vdp_remake vdp_remake.start_index = $vdp_remake vdp_remake.index
scoreboard players add $vdp_remake vdp_remake.start_index 1
