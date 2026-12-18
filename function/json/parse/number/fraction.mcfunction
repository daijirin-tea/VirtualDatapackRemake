# . を削除
scoreboard players add $vdp_remake vdp_remake.index 1
data modify storage vdp_remake: w.data.input_copy set string storage vdp_remake: w.data.input_copy 1

execute if data storage vdp_remake: w.data{input_copy:""} run return run data modify storage vdp_remake: w.data.output set value {error:1b,message:"数値の解析に失敗しました"}
execute if data storage vdp_remake: w.data{input_copy:""} run return run scoreboard players set $vdp_remake vdp_remake.error 1

function vdp_remake:json/parse/number/fraction_digits
