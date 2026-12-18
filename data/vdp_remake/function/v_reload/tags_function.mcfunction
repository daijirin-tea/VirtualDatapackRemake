data modify storage vdp_remake: w.data.left set value "#"
data modify storage vdp_remake: w.data.right set from storage vdp_remake: w.data.namespace.name
function vdp_remake:v_reload/path_join with storage vdp_remake: w.data

data modify storage vdp_remake: w.data.left set from storage vdp_remake: w.data.path
data modify storage vdp_remake: w.data.right set value ":"
function vdp_remake:v_reload/path_join with storage vdp_remake: w.data

data modify storage vdp_remake: w.data.path1 set from storage vdp_remake: w.data.path


data modify storage vdp_remake: w.data.left set from storage vdp_remake: w.data.namespace.name
data modify storage vdp_remake: w.data.right set value ":"
function vdp_remake:v_reload/path_join with storage vdp_remake: w.data

data modify storage vdp_remake: w.data.left set from storage vdp_remake: w.data.path
data modify storage vdp_remake: w.data.right set value "tags/function/"
function vdp_remake:v_reload/path_join with storage vdp_remake: w.data

data modify storage vdp_remake: w.data.path2 set from storage vdp_remake: w.data.path


# パック名は名前空間と異なり空白や引用符を含む場合がある
data modify storage nbt_util: frames append value {input:["datapacks/"]}
data modify storage nbt_util: frames[-1].input append from storage vdp_remake: w.data.datapack.name
function nbt_util:string/join/main
data modify storage vdp_remake: w.data.datapack_path set from storage nbt_util: frames[-1].output
data remove storage nbt_util: frames[-1]

function vdp_remake:__frame__/store
data modify storage vdp_remake: temporary set from storage vdp_remake: w
data modify storage vdp_remake: w set value {input:{}}
data modify storage vdp_remake: w.input.path set from storage vdp_remake: temporary.data.path1
data modify storage vdp_remake: w.input.path2 set from storage vdp_remake: temporary.data.path2
data modify storage vdp_remake: w.input.datapack_path set from storage vdp_remake: temporary.data.datapack_path
data modify storage vdp_remake: w.input.items set from storage vdp_remake: temporary.data.namespace.items[{type:"directory",name:"tags"}].items[{type:"directory",name:"function"}].items
data modify storage vdp_remake: w.input.loaded_copy set from storage vdp_remake: temporary.data.loaded_copy
data modify storage vdp_remake: frames append from storage vdp_remake: w
function vdp_remake:v_reload/tags_function_process/main
data remove storage vdp_remake: frames[-1]
data modify storage vdp_remake: temporary set from storage vdp_remake: w
function vdp_remake:__frame__/load

data modify storage vdp_remake: w.data.child_logs set from storage vdp_remake: temporary.output.logs
function vdp_remake:v_reload/child_logs
