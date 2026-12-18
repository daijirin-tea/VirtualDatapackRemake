#> vdp_remake:mcfunction/split_function/schedule_function/main
#
# schedule function の引数を分解します。
#
# @input storage vdp_remake: w.data.input: string
# @output storage vdp_remake: w.data.output: FourOutputNormalValue

data modify storage vdp_remake: w.data.input_content set string storage vdp_remake: w.data.input 18
data modify storage vdp_remake: w.data.input_content_copy set from storage vdp_remake: w.data.input_content
data modify storage vdp_remake: w.data.left_input_content set value ""
scoreboard players set $vdp_remake vdp_remake.start_index 0
scoreboard players set $vdp_remake vdp_remake.index -1
scoreboard players set $vdp_remake vdp_remake.split_count 0
data modify storage vdp_remake: w.data.arguments_list set value []

# common=0 -> ns無
scoreboard players set $vdp_remake vdp_remake.common 0
function vdp_remake:mcfunction/split_function/schedule_function/each
execute unless data storage vdp_remake: w.data{left_input_content:""} run data modify storage vdp_remake: w.data.arguments_list append from storage vdp_remake: w.data.left_input_content

data modify storage vdp_remake: w.data.path set from storage vdp_remake: w.data.arguments_list[0]
data remove storage vdp_remake: w.data.letter
data modify storage vdp_remake: w.data.letter set string storage vdp_remake: w.data.path 0 1
execute if score $vdp_remake vdp_remake.common matches 0 unless data storage vdp_remake: w.data{letter:"#"} run function vdp_remake:mcfunction/split_function/path_join_1 with storage vdp_remake: w.data
execute if data storage vdp_remake: w.data{letter:":"} run function vdp_remake:mcfunction/split_function/path_join_2 with storage vdp_remake: w.data
execute if data storage vdp_remake: w.data{letter:"#"} run data modify storage vdp_remake: w.data.path set string storage vdp_remake: w.data.path 1
execute if score $vdp_remake vdp_remake.common matches 0 if data storage vdp_remake: w.data{letter:"#"} run function vdp_remake:mcfunction/split_function/path_join_3 with storage vdp_remake: w.data
data remove storage vdp_remake: w.data.letter
data modify storage vdp_remake: w.data.letter set string storage vdp_remake: w.data.path 0 2
execute if data storage vdp_remake: w.data{letter:"#:"} run function vdp_remake:mcfunction/split_function/path_join_4 with storage vdp_remake: w.data

function vdp_remake:mcfunction/split_function/schedule_function/get_time

data modify storage vdp_remake: w.data.output set value [{type:"schedule_function"}]
data modify storage vdp_remake: w.data.output[0].path set from storage vdp_remake: w.data.path
execute store result storage vdp_remake: w.data.output[0].tick int 1 run scoreboard players get $vdp_remake vdp_remake.tick
data remove storage vdp_remake: w.data.third_argument
data modify storage vdp_remake: w.data.third_argument set from storage vdp_remake: w.data.arguments_list[2]
execute if data storage vdp_remake: w.data{third_argument:"append"} run data modify storage vdp_remake: w.data.output[0].append set value 1b
execute unless data storage vdp_remake: w.data{third_argument:"append"} run data modify storage vdp_remake: w.data.output[0].append set value 0b

data modify storage vdp_remake: w.output set from storage vdp_remake: w.data.output
function vdp_remake:__frame__/output
function vdp_remake:reset_score
