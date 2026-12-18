function vdp_remake:json/parse/number/exponent
execute if score $vdp_remake vdp_remake.error matches 1 run return run function vdp_remake:json/parse/return_error

data remove storage vdp_remake: w.data.letter
execute store success score $vdp_remake vdp_remake.success run data modify storage vdp_remake: w.data.letter set string storage vdp_remake: w.data.input_copy 0 1
execute if score $vdp_remake vdp_remake.success matches 0 run return run function vdp_remake:json/parse/number/try_return_number

execute if score $vdp_remake vdp_remake.mode matches 1 run return run function vdp_remake:json/parse/number/mode1

data modify storage vdp_remake: w.data.output set value {error:1b,message:"数値の解析に失敗しました"}
function vdp_remake:json/parse/return_error
