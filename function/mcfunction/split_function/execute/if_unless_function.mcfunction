data modify storage vdp_remake: util set value {}
data modify storage vdp_remake: util.input set from storage vdp_remake: w.data.output_item_list
data modify storage vdp_remake: util.input append from storage vdp_remake: w.data.split_result[0].argument
data modify storage vdp_remake: util.input append value " "
data modify storage nbt_util: frames append from storage vdp_remake: util
function nbt_util:string/join/main
data modify storage vdp_remake: util set from storage nbt_util: frames[-1]
data remove storage nbt_util: frames[-1]
data modify storage vdp_remake: w.data.output_item set from storage vdp_remake: util.output

data modify storage vdp_remake: w.data.path set from storage vdp_remake: w.data.split_result_third
data modify storage vdp_remake: w.data.path_copy set from storage vdp_remake: w.data.path
scoreboard players set $vdp_remake vdp_remake.common 0
function vdp_remake:mcfunction/split_function/execute/if_unless_function_colon
data remove storage vdp_remake: w.data.letter
data modify storage vdp_remake: w.data.letter set string storage vdp_remake: w.data.path 0 1
execute if score $vdp_remake vdp_remake.common matches 0 unless data storage vdp_remake: w.data{letter:"#"} run function vdp_remake:mcfunction/split_function/path_join_1 with storage vdp_remake: w.data
execute if data storage vdp_remake: w.data{letter:":"} run function vdp_remake:mcfunction/split_function/path_join_2 with storage vdp_remake: w.data
execute if data storage vdp_remake: w.data{letter:"#"} run data modify storage vdp_remake: w.data.path set string storage vdp_remake: w.data.path 1
execute if score $vdp_remake vdp_remake.common matches 0 if data storage vdp_remake: w.data{letter:"#"} run function vdp_remake:mcfunction/split_function/path_join_3 with storage vdp_remake: w.data
data remove storage vdp_remake: w.data.letter
data modify storage vdp_remake: w.data.letter set string storage vdp_remake: w.data.path 0 2
execute if data storage vdp_remake: w.data{letter:"#:"} run function vdp_remake:mcfunction/split_function/path_join_4 with storage vdp_remake: w.data

data modify storage vdp_remake: w.data.output_list append from storage vdp_remake: w.data.output_item
data modify storage vdp_remake: w.data.output_list append value {type:"execute_if_unless_function"}
data modify storage vdp_remake: w.data.output_list[-1].path set from storage vdp_remake: w.data.path

data remove storage vdp_remake: w.data.split_result[0]
data remove storage vdp_remake: w.data.split_result[0]
data remove storage vdp_remake: w.data.split_result[0]
data modify storage vdp_remake: w.data.output_item_list set value [' ']

function vdp_remake:mcfunction/split_function/execute/each
