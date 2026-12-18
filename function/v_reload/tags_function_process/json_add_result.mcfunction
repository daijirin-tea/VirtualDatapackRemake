data modify storage vdp_remake: w.data.item set value {}
data modify storage vdp_remake: w.data.item.path set from storage vdp_remake: w.data.path1
data modify storage vdp_remake: w.data.item.value set from storage vdp_remake: w.data.result_values

$execute unless data storage vdp_remake: loaded.tags_function.one[{path:"$(path1)"}] run return run data modify storage vdp_remake: loaded.tags_function.one append from storage vdp_remake: w.data.item
$data modify storage vdp_remake: loaded.tags_function.one[{path:"$(path1)"}] set from storage vdp_remake: w.data.item
