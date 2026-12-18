#> vdp_remake:json/parse/string/main
#
# 文字列を解析します。
#
# @input storage vdp_remake: w.data.input_trimmed: string
# @output storage vdp_remake: w.data.output: compound

# " の削除
data modify storage vdp_remake: w.data.input_string set from storage vdp_remake: w.data.input_trimmed
data modify storage vdp_remake: w.data.input_copy set string storage vdp_remake: w.data.input_string 1
scoreboard players set $vdp_remake vdp_remake.index 1

data modify storage vdp_remake: w.data.output_string_list set value []
scoreboard players set $vdp_remake vdp_remake.start_index 1
scoreboard players set $vdp_remake vdp_remake.error 0
function vdp_remake:json/parse/string/each
execute if score $vdp_remake vdp_remake.error matches 1 run data modify storage vdp_remake: w.data.output set value {error:1b,message:"文字列の解析に失敗しました"}
execute if score $vdp_remake vdp_remake.error matches 1 run return run function vdp_remake:json/parse/return_error

execute store result storage vdp_remake: w.data.start_index int 1 run scoreboard players get $vdp_remake vdp_remake.start_index
execute store result storage vdp_remake: w.data.index_minus_1 int 1 run scoreboard players remove $vdp_remake vdp_remake.index 1
scoreboard players add $vdp_remake vdp_remake.index 1
function vdp_remake:json/parse/string/string_end with storage vdp_remake: w.data

execute if score $vdp_remake vdp_remake.mode matches 0 unless data storage vdp_remake: w.data{input_copy:""} run return run function vdp_remake:json/parse/return_error

data modify storage vdp_remake: w.data.output set value {error:0b,value:{type:"string"}}
execute unless data storage vdp_remake: w.data.output_string_list[1] run data modify storage vdp_remake: w.data.output.value.value set from storage vdp_remake: w.data.output_string_list[0]
execute unless data storage vdp_remake: w.data.output_string_list[1] run data modify storage vdp_remake: w.data.output.nbt set from storage vdp_remake: w.data.output_string_list[0]
execute if data storage vdp_remake: w.data.output_string_list[1] run function vdp_remake:json/parse/string/join

execute if score $vdp_remake vdp_remake.mode matches 1 run data modify storage vdp_remake: w.data.output.left_part set from storage vdp_remake: w.data.input_copy

data modify storage vdp_remake: w.output set from storage vdp_remake: w.data.output
function vdp_remake:__frame__/output
function vdp_remake:reset_score
