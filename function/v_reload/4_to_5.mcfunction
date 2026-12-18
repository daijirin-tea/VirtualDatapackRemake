data remove storage vdp_remake: w.data.four_item
execute store success score $vdp_remake vdp_remake.success run data modify storage vdp_remake: w.data.four_item set from storage vdp_remake: w.data.four_copy[0]
execute if score $vdp_remake vdp_remake.success matches 0 run return 1
data remove storage vdp_remake: w.data.four_copy[0]

function vdp_remake:__frame__/store
data modify storage vdp_remake: temporary set from storage vdp_remake: w
data modify storage vdp_remake: w set value {}
data modify storage vdp_remake: w.input set from storage vdp_remake: temporary.data.four_item.value
data modify storage vdp_remake: frames append from storage vdp_remake: w
function vdp_remake:mcfunction/4_to_5/main
data remove storage vdp_remake: frames[-1]
data modify storage vdp_remake: temporary set from storage vdp_remake: w
function vdp_remake:__frame__/load

execute if data storage vdp_remake: temporary.output{error:1b} run function vdp_remake:v_reload/mcfunction_load_fail with storage vdp_remake: w.data.four_item
execute if data storage vdp_remake: temporary.output{error:1b} run return run function vdp_remake:v_reload/4_to_5

data modify storage vdp_remake: w.data.five_item set value {}
data modify storage vdp_remake: w.data.five_item.path set from storage vdp_remake: w.data.four_item.path
data modify storage vdp_remake: w.data.five_item.value set from storage vdp_remake: temporary.output.result
data modify storage vdp_remake: loaded.function.five append from storage vdp_remake: w.data.five_item

function vdp_remake:v_reload/4_to_5
