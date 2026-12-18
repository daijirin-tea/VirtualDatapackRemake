data remove storage vdp_remake: w.data.namespace
execute store success score $vdp_remake vdp_remake.success run data modify storage vdp_remake: w.data.namespace set from storage vdp_remake: w.data.namespaces[0]
execute if score $vdp_remake vdp_remake.success matches 0 run return 1
data remove storage vdp_remake: w.data.namespaces[0]

execute unless data storage vdp_remake: w.data.namespace{type:"directory"} run return run function vdp_remake:v_reload/namespace

function vdp_remake:__frame__/store
data modify storage vdp_remake: temporary set from storage vdp_remake: w
data modify storage vdp_remake: w set value {}
data modify storage vdp_remake: w.input set from storage vdp_remake: temporary.data.namespace.name
data modify storage vdp_remake: frames append from storage vdp_remake: w
function vdp_remake:v_reload/name_validator/main
data remove storage vdp_remake: frames[-1]
data modify storage vdp_remake: temporary set from storage vdp_remake: w
function vdp_remake:__frame__/load

execute if data storage vdp_remake: temporary{output:0b} run return run function vdp_remake:v_reload/namespace

execute if data storage vdp_remake: w.data.namespace.items[{type:"directory",name:"function"}] run function vdp_remake:v_reload/function
execute if data storage vdp_remake: w.data.namespace.items[{type:"directory",name:"tags"}].items[{type:"directory",name:"function"}] run function vdp_remake:v_reload/tags_function

function vdp_remake:v_reload/namespace
