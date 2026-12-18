data modify storage vdp_remake: w.data.left set from storage vdp_remake: w.data.input.path
data modify storage vdp_remake: w.data.right set from storage vdp_remake: w.data.item.name
function vdp_remake:v_reload/path_join with storage vdp_remake: w.data

data modify storage vdp_remake: util set value {}
data modify storage vdp_remake: util.input set from storage vdp_remake: w.data.item.value
data modify storage nbt_util: frames append from storage vdp_remake: util
function nbt_util:string/quote/main
data modify storage vdp_remake: util set from storage nbt_util: frames[-1]
data remove storage nbt_util: frames[-1]

data modify storage vdp_remake: w.data.quoted_value set from storage vdp_remake: util.output

function vdp_remake:v_reload/function_process/mcfunction_load with storage vdp_remake: w.data
