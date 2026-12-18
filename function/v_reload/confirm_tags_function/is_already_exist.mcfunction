$execute if data storage vdp_remake: loaded.tags_function.two[{path:"$(path)"}] run data modify storage vdp_remake: w.data.output.value set from storage vdp_remake: loaded.tags_function.two[{path:"$(path)"}].value
$execute if data storage vdp_remake: loaded.tags_function.two[{path:"$(path)"}] run return run scoreboard players set $vdp_remake vdp_remake.continue 0

$data modify storage vdp_remake: w.data.values set from storage vdp_remake: loaded.tags_function.one[{path:"$(path)"}].value
$data remove storage vdp_remake: loaded.tags_function.one[{path:"$(path)"}]
