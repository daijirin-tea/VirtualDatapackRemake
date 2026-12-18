$data modify storage vdp_remake: w.data.string_part2 set value "$(string_part)"
execute unless data storage vdp_remake: w.data{string_part2:""} run data modify storage vdp_remake: w.data.output_string_list append from storage vdp_remake: w.data.string_part2
data modify storage vdp_remake: w.data.output_string_list append value "/"

scoreboard players operation $vdp_remake vdp_remake.start_index = $vdp_remake vdp_remake.index
