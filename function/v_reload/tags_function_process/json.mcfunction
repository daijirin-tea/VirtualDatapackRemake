data modify storage vdp_remake: w.data.left set from storage vdp_remake: w.data.input.path
data modify storage vdp_remake: w.data.right set from storage vdp_remake: w.data.item.name
function vdp_remake:v_reload/path_join with storage vdp_remake: w.data

data modify storage vdp_remake: w.data.path1 set from storage vdp_remake: w.data.path


data modify storage vdp_remake: w.data.left set from storage vdp_remake: w.data.input.path2
data modify storage vdp_remake: w.data.right set from storage vdp_remake: w.data.item.name
function vdp_remake:v_reload/path_join with storage vdp_remake: w.data

data modify storage vdp_remake: w.data.left set from storage vdp_remake: w.data.path
data modify storage vdp_remake: w.data.right set value ".json"
function vdp_remake:v_reload/path_join with storage vdp_remake: w.data

data modify storage vdp_remake: w.data.path2 set from storage vdp_remake: w.data.path


function vdp_remake:v_reload/tags_function_process/json_set_result_values with storage vdp_remake: w.data

function vdp_remake:__frame__/store
data modify storage vdp_remake: temporary set from storage vdp_remake: w
data modify storage vdp_remake: w set value {}
data modify storage vdp_remake: w.input set from storage vdp_remake: temporary.data.item.value
data modify storage vdp_remake: frames append from storage vdp_remake: w
function vdp_remake:json/parse/main
data remove storage vdp_remake: frames[-1]
data modify storage vdp_remake: temporary set from storage vdp_remake: w
function vdp_remake:__frame__/load

execute if data storage vdp_remake: temporary.output{error:1b} run return run function vdp_remake:v_reload/tags_function_process/json_load_fail

data modify storage vdp_remake: w.data.json set from storage vdp_remake: temporary.output.value

execute unless data storage vdp_remake: w.data.json{type:"object"} run return run function vdp_remake:v_reload/tags_function_process/json_load_fail

execute unless data storage vdp_remake: w.data.json.value[{key:"values"}].value{type:"list"} run return run function vdp_remake:v_reload/tags_function_process/json_load_fail

execute if data storage vdp_remake: w.data.json.value[{key:"replace"}] unless data storage vdp_remake: w.data.json.value[{key:"replace"}].value{type:"boolean"} run return run function vdp_remake:v_reload/tags_function_process/json_load_fail
execute if data storage vdp_remake: w.data.json.value[{key:"replace"}].value{type:"boolean",value:1b} run data modify storage vdp_remake: w.data.result_values set value []

scoreboard players set $vdp_remake vdp_remake.continue 1
data modify storage vdp_remake: w.data.values set from storage vdp_remake: w.data.json.value[{key:"values"}].value.value
function vdp_remake:v_reload/tags_function_process/json_each

execute if score $vdp_remake vdp_remake.continue matches 0 run return run function vdp_remake:v_reload/tags_function_process/json_load_fail

function vdp_remake:v_reload/tags_function_process/json_add_result with storage vdp_remake: w.data
