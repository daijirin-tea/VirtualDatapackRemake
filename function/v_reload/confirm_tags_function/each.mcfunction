data remove storage vdp_remake: w.data.value
execute store success score $vdp_remake vdp_remake.success run data modify storage vdp_remake: w.data.value set from storage vdp_remake: w.data.values[0]
execute if score $vdp_remake vdp_remake.success matches 0 run return 1
data remove storage vdp_remake: w.data.values[0]

data remove storage vdp_remake: w.data.letter
data modify storage vdp_remake: w.data.letter set string storage vdp_remake: w.data.value.id 0 1
execute unless data storage vdp_remake: w.data{letter:"#"} run function vdp_remake:v_reload/confirm_tags_function/function with storage vdp_remake: w.data.value
execute if data storage vdp_remake: w.data{letter:"#"} run function vdp_remake:v_reload/confirm_tags_function/tag with storage vdp_remake: w.data.value

function vdp_remake:v_reload/confirm_tags_function/each
