# e, E を削除
scoreboard players add $vdp_remake vdp_remake.index 1
data modify storage vdp_remake: w.data.input_copy set string storage vdp_remake: w.data.input_copy 1

data remove storage vdp_remake: w.data.letter
execute store success score $vdp_remake vdp_remake.success run data modify storage vdp_remake: w.data.letter set string storage vdp_remake: w.data.input_copy 0 1
execute if score $vdp_remake vdp_remake.success matches 0 run data modify storage vdp_remake: w.data.output set value {error:1b,message:"数値の解析に失敗しました"}
execute if score $vdp_remake vdp_remake.success matches 0 run return run scoreboard players set $vdp_remake vdp_remake.error 1
execute if data storage vdp_remake: w.data{letter:"+"} run scoreboard players add $vdp_remake vdp_remake.index 1
execute if data storage vdp_remake: w.data{letter:"+"} run data modify storage vdp_remake: w.data.input_copy set string storage vdp_remake: w.data.input_copy 1
execute if data storage vdp_remake: w.data{letter:"-"} run scoreboard players add $vdp_remake vdp_remake.index 1
execute if data storage vdp_remake: w.data{letter:"-"} run data modify storage vdp_remake: w.data.input_copy set string storage vdp_remake: w.data.input_copy 1

data remove storage vdp_remake: w.data.letter
execute store success score $vdp_remake vdp_remake.success run data modify storage vdp_remake: w.data.letter set string storage vdp_remake: w.data.input_copy 0 1
execute if score $vdp_remake vdp_remake.success matches 0 run data modify storage vdp_remake: w.data.output set value {error:1b,message:"数値の解析に失敗しました"}
execute if score $vdp_remake vdp_remake.success matches 0 run return run scoreboard players set $vdp_remake vdp_remake.error 1

function vdp_remake:json/parse/number/exponent_digits
