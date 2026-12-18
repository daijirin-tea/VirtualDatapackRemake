data remove storage vdp_remake: w.data.letter
data modify storage vdp_remake: w.data.letter set string storage vdp_remake: w.data.id_copy 0 1
execute if data storage vdp_remake: w.data{letter:"#"} run data modify storage vdp_remake: w.data.id_copy set string storage vdp_remake: w.data.id_copy 1

scoreboard players set $vdp_remake vdp_remake.common 0
function vdp_remake:v_reload/tags_function_process/id_each
