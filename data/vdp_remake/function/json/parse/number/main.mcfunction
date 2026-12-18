#> vdp_remake:json/parse/number/main
#
# 数値を解析します。
#
# @input storage vdp_remake: w.data.input_trimmed: string
# @output storage vdp_remake: w.data.output: compound

data modify storage vdp_remake: w.data.input_copy set from storage vdp_remake: w.data.input_trimmed

# -の削除
data remove storage vdp_remake: w.data.letter
execute store success score $vdp_remake vdp_remake.success run data modify storage vdp_remake: w.data.letter set string storage vdp_remake: w.data.input_copy 0 1
execute if score $vdp_remake vdp_remake.success matches 0 run return run function vdp_remake:json/parse/return_error
execute if data storage vdp_remake: w.data{letter:"-"} run scoreboard players add $vdp_remake vdp_remake.index 1
execute if data storage vdp_remake: w.data{letter:"-"} run data modify storage vdp_remake: w.data.input_copy set string storage vdp_remake: w.data.input_copy 1

data remove storage vdp_remake: w.data.letter
execute store success score $vdp_remake vdp_remake.success run data modify storage vdp_remake: w.data.letter set string storage vdp_remake: w.data.input_copy 0 1
scoreboard players add $vdp_remake vdp_remake.index 1
data modify storage vdp_remake: w.data.input_copy set string storage vdp_remake: w.data.input_copy 1
execute if score $vdp_remake vdp_remake.success matches 0 run return run function vdp_remake:json/parse/return_error
execute if data storage vdp_remake: w.data{letter:"0"} run return run function vdp_remake:json/parse/number/integer_0
execute if data storage vdp_remake: w.data{letter:"1"} run return run function vdp_remake:json/parse/number/integer
execute if data storage vdp_remake: w.data{letter:"2"} run return run function vdp_remake:json/parse/number/integer
execute if data storage vdp_remake: w.data{letter:"3"} run return run function vdp_remake:json/parse/number/integer
execute if data storage vdp_remake: w.data{letter:"4"} run return run function vdp_remake:json/parse/number/integer
execute if data storage vdp_remake: w.data{letter:"5"} run return run function vdp_remake:json/parse/number/integer
execute if data storage vdp_remake: w.data{letter:"6"} run return run function vdp_remake:json/parse/number/integer
execute if data storage vdp_remake: w.data{letter:"7"} run return run function vdp_remake:json/parse/number/integer
execute if data storage vdp_remake: w.data{letter:"8"} run return run function vdp_remake:json/parse/number/integer
execute if data storage vdp_remake: w.data{letter:"9"} run return run function vdp_remake:json/parse/number/integer

data modify storage vdp_remake: w.data.output set value {error:1b,message:"数値の解析に失敗しました"}
function vdp_remake:json/parse/return_error
