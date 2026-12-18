data remove storage vdp_remake: w.data.letter
execute store success score $vdp_remake vdp_remake.success run data modify storage vdp_remake: w.data.letter set string storage vdp_remake: w.data.input_copy 0 1
execute if score $vdp_remake vdp_remake.success matches 0 run return 1
execute unless data storage vdp_remake: w.data{letter:" "} unless data storage vdp_remake: w.data{letter:"\n"} unless data storage vdp_remake: w.data{letter:"\r"} unless data storage vdp_remake: w.data{letter:"\t"} run return 1

data modify storage vdp_remake: w.data.input_copy set string storage vdp_remake: w.data.input_copy 1
scoreboard players add $vdp_remake vdp_remake.index 1

function vdp_remake:json/parse/list/remove_whitespace
