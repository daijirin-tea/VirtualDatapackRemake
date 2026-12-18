data remove storage vdp_remake: w.data.one_item
execute store success score $vdp_remake vdp_remake.success run data modify storage vdp_remake: w.data.one_item set from storage vdp_remake: loaded.tags_function.one[0]
execute if score $vdp_remake vdp_remake.success matches 0 run return 1

function vdp_remake:__frame__/store
data modify storage vdp_remake: temporary set from storage vdp_remake: w
data modify storage vdp_remake: w set value {input:{redirected_from:[]}}
data modify storage vdp_remake: w.input.path set from storage vdp_remake: temporary.data.one_item.path
data modify storage vdp_remake: frames append from storage vdp_remake: w
function vdp_remake:v_reload/confirm_tags_function/main
data remove storage vdp_remake: frames[-1]
data modify storage vdp_remake: temporary set from storage vdp_remake: w
function vdp_remake:__frame__/load

data modify storage vdp_remake: w.data.child_logs set from storage vdp_remake: temporary.output.logs
function vdp_remake:v_reload/child_logs

function vdp_remake:v_reload/confirm_tags_function
