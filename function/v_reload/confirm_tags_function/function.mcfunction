$execute if data storage vdp_remake: w.data.duplication_checker."$(id)" run return 1

$execute if data storage vdp_remake: loaded.function.four[{path:"$(id)"}] run data modify storage vdp_remake: w.data.duplication_checker."$(id)" set value 1b
$execute if data storage vdp_remake: loaded.function.four[{path:"$(id)"}] run return run data modify storage vdp_remake: w.data.output.value append from storage vdp_remake: w.data.value.id

function vdp_remake:v_reload/confirm_tags_function/missing_reference
