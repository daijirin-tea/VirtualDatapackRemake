data remove storage vdp_remake: w.data.value
execute store success score $vdp_remake vdp_remake.success run data modify storage vdp_remake: w.data.value set from storage vdp_remake: w.data.values[0]
execute if score $vdp_remake vdp_remake.success matches 0 run return 1
data remove storage vdp_remake: w.data.values[0]

execute unless data storage vdp_remake: w.data.value{type:"string"} unless data storage vdp_remake: w.data.value{type:"compound"}.value[{key:"id"}].value{type:"string"} run return run scoreboard players set $vdp_remake vdp_remake.continue 0

execute if data storage vdp_remake: w.data.value{type:"compound"} if data storage vdp_remake: w.data.value.value[{key:"required"}].value unless data storage vdp_remake: w.data.value{type:"compound"}.value[{key:"required"}].value{type:"boolean"} run return run scoreboard players set $vdp_remake vdp_remake.continue 0

data modify storage vdp_remake: w.data.result_value set value {required:1b}
execute if data storage vdp_remake: w.data.value{type:"compound"} if data storage vdp_remake: w.data.value.value[{key:"required"}].value run data modify storage vdp_remake: w.data.result_value.required set from storage vdp_remake: w.data.value{type:"compound"}.value[{key:"required"}].value.value
execute if data storage vdp_remake: w.data.value{type:"compound"} run data modify storage vdp_remake: w.data.result_value.id set from storage vdp_remake: w.data.value.value[{key:"id"}].value.value
execute if data storage vdp_remake: w.data.value{type:"string"} run data modify storage vdp_remake: w.data.result_value.id set from storage vdp_remake: w.data.value.value
data modify storage vdp_remake: w.data.result_value.from set from storage vdp_remake: w.data.input.datapack_path

data modify storage vdp_remake: w.data.id_copy set from storage vdp_remake: w.data.result_value.id
function vdp_remake:v_reload/tags_function_process/id
execute if score $vdp_remake vdp_remake.continue matches 0 run return 1

# 関数 & ns無
data remove storage vdp_remake: w.data.letter
data modify storage vdp_remake: w.data.letter set string storage vdp_remake: w.data.result_value.id 0 1
execute unless data storage vdp_remake: w.data{letter:"#"} unless score $vdp_remake vdp_remake.common matches 2 run data modify storage vdp_remake: w.data.left set value "minecraft:"
execute unless data storage vdp_remake: w.data{letter:"#"} unless score $vdp_remake vdp_remake.common matches 2 run data modify storage vdp_remake: w.data.right set from storage vdp_remake: w.data.result_value.id
execute unless data storage vdp_remake: w.data{letter:"#"} unless score $vdp_remake vdp_remake.common matches 2 run function vdp_remake:v_reload/path_join with storage vdp_remake: w.data
execute unless data storage vdp_remake: w.data{letter:"#"} unless score $vdp_remake vdp_remake.common matches 2 run data modify storage vdp_remake: w.data.result_value.id set from storage vdp_remake: w.data.path
# 関数 & ns空文字
execute if data storage vdp_remake: w.data{letter:":"} run data modify storage vdp_remake: w.data.left set value "minecraft"
execute if data storage vdp_remake: w.data{letter:":"} run data modify storage vdp_remake: w.data.right set from storage vdp_remake: w.data.result_value.id
execute if data storage vdp_remake: w.data{letter:":"} run function vdp_remake:v_reload/path_join with storage vdp_remake: w.data
execute if data storage vdp_remake: w.data{letter:":"} run data modify storage vdp_remake: w.data.result_value.id set from storage vdp_remake: w.data.path
# タグ & ns無
execute if data storage vdp_remake: w.data{letter:"#"} unless score $vdp_remake vdp_remake.common matches 2 run data modify storage vdp_remake: w.data.left set value "#minecraft:"
execute if data storage vdp_remake: w.data{letter:"#"} unless score $vdp_remake vdp_remake.common matches 2 run data modify storage vdp_remake: w.data.right set string storage vdp_remake: w.data.result_value.id 1
execute if data storage vdp_remake: w.data{letter:"#"} unless score $vdp_remake vdp_remake.common matches 2 run function vdp_remake:v_reload/path_join with storage vdp_remake: w.data
execute if data storage vdp_remake: w.data{letter:"#"} unless score $vdp_remake vdp_remake.common matches 2 run data modify storage vdp_remake: w.data.result_value.id set from storage vdp_remake: w.data.path
# タグ & ns空文字
data remove storage vdp_remake: w.data.letter
data modify storage vdp_remake: w.data.letter set string storage vdp_remake: w.data.result_value.id 0 2
execute if data storage vdp_remake: w.data{letter:"#:"} run data modify storage vdp_remake: w.data.left set value "#minecraft"
execute if data storage vdp_remake: w.data{letter:"#:"} run data modify storage vdp_remake: w.data.right set string storage vdp_remake: w.data.result_value.id 1
execute if data storage vdp_remake: w.data{letter:"#:"} run function vdp_remake:v_reload/path_join with storage vdp_remake: w.data
execute if data storage vdp_remake: w.data{letter:"#:"} run data modify storage vdp_remake: w.data.result_value.id set from storage vdp_remake: w.data.path

data modify storage vdp_remake: w.data.result_values append from storage vdp_remake: w.data.result_value

function vdp_remake:v_reload/tags_function_process/json_each
