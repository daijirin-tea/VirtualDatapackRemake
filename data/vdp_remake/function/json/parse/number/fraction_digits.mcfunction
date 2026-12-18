data remove storage vdp_remake: w.data.letter
execute store success score $vdp_remake vdp_remake.success run data modify storage vdp_remake: w.data.letter set string storage vdp_remake: w.data.input_copy 0 1
execute if score $vdp_remake vdp_remake.success matches 0 run return 1
execute unless data storage vdp_remake: w.data{letter:"0"} unless data storage vdp_remake: w.data{letter:"1"} unless data storage vdp_remake: w.data{letter:"2"} unless data storage vdp_remake: w.data{letter:"3"} unless data storage vdp_remake: w.data{letter:"4"} unless data storage vdp_remake: w.data{letter:"5"} unless data storage vdp_remake: w.data{letter:"6"} unless data storage vdp_remake: w.data{letter:"7"} unless data storage vdp_remake: w.data{letter:"8"} unless data storage vdp_remake: w.data{letter:"9"} run return 1

scoreboard players add $vdp_remake vdp_remake.index 1
data modify storage vdp_remake: w.data.input_copy set string storage vdp_remake: w.data.input_copy 1

function vdp_remake:json/parse/number/fraction_digits
