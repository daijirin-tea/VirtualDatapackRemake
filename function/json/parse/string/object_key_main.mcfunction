# " の削除
data modify storage vdp_remake: w.data.input_string set from storage vdp_remake: w.data.input_copy
data remove storage vdp_remake: w.data.letter
execute store success score $vdp_remake vdp_remake.success run data modify storage vdp_remake: w.data.letter set string storage vdp_remake: w.data.input_string 0 1
execute if score $vdp_remake vdp_remake.success matches 0 run return run scoreboard players set $vdp_remake vdp_remake.error 1
execute unless data storage vdp_remake: w.data{letter:"\""} run return run scoreboard players set $vdp_remake vdp_remake.error 1
data modify storage vdp_remake: w.data.input_copy set string storage vdp_remake: w.data.input_string 1
scoreboard players set $vdp_remake vdp_remake.index 1

data modify storage vdp_remake: w.data.output_string_list set value []
scoreboard players set $vdp_remake vdp_remake.start_index 1
scoreboard players set $vdp_remake vdp_remake.error 0
function vdp_remake:json/parse/string/each
execute if score $vdp_remake vdp_remake.error matches 1 run data modify storage vdp_remake: w.data.output set value {error:1b,message:"文字列の解析に失敗しました"}
execute if score $vdp_remake vdp_remake.error matches 1 run return 1

execute store result storage vdp_remake: w.data.start_index int 1 run scoreboard players get $vdp_remake vdp_remake.start_index
execute store result storage vdp_remake: w.data.index_minus_1 int 1 run scoreboard players remove $vdp_remake vdp_remake.index 1
scoreboard players add $vdp_remake vdp_remake.index 1
function vdp_remake:json/parse/string/string_end with storage vdp_remake: w.data

execute unless data storage vdp_remake: w.data.output_string_list[1] run data modify storage vdp_remake: w.data.key set from storage vdp_remake: w.data.output_string_list[0]
execute if data storage vdp_remake: w.data.output_string_list[1] run function vdp_remake:json/parse/string/join_key
