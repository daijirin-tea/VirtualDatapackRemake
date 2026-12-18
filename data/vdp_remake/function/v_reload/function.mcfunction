data modify storage vdp_remake: w.data.left set from storage vdp_remake: w.data.namespace.name
data modify storage vdp_remake: w.data.right set value ":"
function vdp_remake:v_reload/path_join with storage vdp_remake: w.data

function vdp_remake:__frame__/store
data modify storage vdp_remake: temporary set from storage vdp_remake: w
data modify storage vdp_remake: w set value {input:{}}
data modify storage vdp_remake: w.input.path set from storage vdp_remake: temporary.data.path
data modify storage vdp_remake: w.input.items set from storage vdp_remake: temporary.data.namespace.items[{type:"directory",name:"function"}].items
data modify storage vdp_remake: w.input.loaded_copy set from storage vdp_remake: temporary.data.loaded_copy
data modify storage vdp_remake: frames append from storage vdp_remake: w
function vdp_remake:v_reload/function_process/main
data remove storage vdp_remake: frames[-1]
data modify storage vdp_remake: temporary set from storage vdp_remake: w
function vdp_remake:__frame__/load

data modify storage vdp_remake: w.data.child_logs set from storage vdp_remake: temporary.output.logs
function vdp_remake:v_reload/child_logs
