scoreboard players add $vdp_remake vdp_remake.index 1
data remove storage vdp_remake: w.data.letter
execute store success score $vdp_remake vdp_remake.success run data modify storage vdp_remake: w.data.letter set string storage vdp_remake: w.data.input_copy 0 1
execute if score $vdp_remake vdp_remake.success matches 0 run return run scoreboard players set $vdp_remake vdp_remake.error 1
data modify storage vdp_remake: w.data.input_copy set string storage vdp_remake: w.data.input_copy 1

execute if data storage vdp_remake: w.data{letter:"\""} run return 1
execute if data storage vdp_remake: w.data{letter:"\\"} run return run function vdp_remake:json/parse/string/each_escaped

function vdp_remake:json/parse/string/each
