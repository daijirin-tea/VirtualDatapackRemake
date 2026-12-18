data modify storage vdp_remake: w.data.left set from storage vdp_remake: w.data.input.path
data modify storage vdp_remake: w.data.right set from storage vdp_remake: w.data.item.name
function vdp_remake:v_reload/path_join with storage vdp_remake: w.data

data modify storage vdp_remake: w.data.left set from storage vdp_remake: w.data.path
data modify storage vdp_remake: w.data.right set value "/"
function vdp_remake:v_reload/path_join with storage vdp_remake: w.data

data modify storage vdp_remake: w.data.path1 set from storage vdp_remake: w.data.path


data modify storage vdp_remake: w.data.left set from storage vdp_remake: w.data.input.path2
data modify storage vdp_remake: w.data.right set from storage vdp_remake: w.data.item.name
function vdp_remake:v_reload/path_join with storage vdp_remake: w.data

data modify storage vdp_remake: w.data.left set from storage vdp_remake: w.data.path
data modify storage vdp_remake: w.data.right set value "/"
function vdp_remake:v_reload/path_join with storage vdp_remake: w.data

data modify storage vdp_remake: w.data.path2 set from storage vdp_remake: w.data.path


function vdp_remake:__frame__/store
data modify storage vdp_remake: temporary set from storage vdp_remake: w
data modify storage vdp_remake: w set value {input:{}}
data modify storage vdp_remake: w.input.path set from storage vdp_remake: temporary.data.path1
data modify storage vdp_remake: w.input.path2 set from storage vdp_remake: temporary.data.path2
data modify storage vdp_remake: w.input.items set from storage vdp_remake: temporary.data.item.items
data modify storage vdp_remake: w.input.datapack_path set from storage vdp_remake: temporary.data.input.datapack_path
data modify storage vdp_remake: w.input.loaded_copy set from storage vdp_remake: temporary.data.loaded_copy
data modify storage vdp_remake: frames append from storage vdp_remake: w
function vdp_remake:v_reload/tags_function_process/main
data remove storage vdp_remake: frames[-1]
data modify storage vdp_remake: temporary set from storage vdp_remake: w
function vdp_remake:__frame__/load
