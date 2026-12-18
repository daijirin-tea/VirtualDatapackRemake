data remove storage vdp_remake: w.data.item
execute store success score $vdp_remake vdp_remake.success run data modify storage vdp_remake: w.data.item set from storage vdp_remake: w.data.items[0]
execute if score $vdp_remake vdp_remake.success matches 0 run return 1
data remove storage vdp_remake: w.data.items[0]

function vdp_remake:__frame__/store
data modify storage vdp_remake: temporary set from storage vdp_remake: w
data modify storage vdp_remake: w set value {}
data modify storage vdp_remake: w.input set from storage vdp_remake: temporary.data.item.name
data modify storage vdp_remake: frames append from storage vdp_remake: w
function vdp_remake:v_reload/name_validator/main
data remove storage vdp_remake: frames[-1]
data modify storage vdp_remake: temporary set from storage vdp_remake: w
function vdp_remake:__frame__/load

execute if data storage vdp_remake: temporary{output:0b} run return run function vdp_remake:v_reload/tags_function_process/each

execute if data storage vdp_remake: w.data.item{type:"file"} unless data storage vdp_remake: w.data.item{extension:".json"} run return run function vdp_remake:v_reload/tags_function_process/each

execute if data storage vdp_remake: w.data.item{type:"file"} run function vdp_remake:v_reload/tags_function_process/json
execute if data storage vdp_remake: w.data.item{type:"directory"} run function vdp_remake:v_reload/tags_function_process/directory

function vdp_remake:v_reload/tags_function_process/each
