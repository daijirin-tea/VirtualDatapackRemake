data remove storage vdp_remake: w.data.four_value
$execute store success score $vdp_remake vdp_remake.success run data modify storage vdp_remake: w.data.four_value set from storage vdp_remake: w.data.loaded_copy.function.four[{base_value:$(quoted_value)}].value
execute if score $vdp_remake vdp_remake.success matches 0 run return run function vdp_remake:v_reload/function_process/mcfunction_load2 with storage vdp_remake: w.data

$data modify storage vdp_remake: loaded.function.four[{path:"$(path)"}].base_value set from storage vdp_remake: w.data.item.value
$data modify storage vdp_remake: loaded.function.four[{path:"$(path)"}].value set from storage vdp_remake: w.data.four_value
