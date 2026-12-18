data remove storage vdp_remake: w.data.letter
data modify storage vdp_remake: w.data.letter set string storage vdp_remake: w.data.line_value_item.path 0 1
$execute if data storage vdp_remake: w.data{letter:"#"} if data storage vdp_remake: loaded.tags_function.two[{path:"$(path)"}] run return run scoreboard players set $vdp_remake vdp_remake.mode 1
$execute unless data storage vdp_remake: w.data{letter:"#"} if data storage vdp_remake: loaded.function.four[{path:"$(path)"}] run return run scoreboard players set $vdp_remake vdp_remake.mode 1
