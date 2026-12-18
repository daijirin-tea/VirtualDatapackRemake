$execute if data storage vdp_remake: w.data.input{path:"$(id)"} run return run function vdp_remake:v_reload/confirm_tags_function/missing_reference
$execute if data storage vdp_remake: w.data.input.redirected_from[{path:"$(id)"}] run return run function vdp_remake:v_reload/confirm_tags_function/missing_reference

function vdp_remake:__frame__/store
data modify storage vdp_remake: temporary set from storage vdp_remake: w
data modify storage vdp_remake: w set value {}
data modify storage vdp_remake: w.input set from storage vdp_remake: temporary.data.input
data modify storage vdp_remake: w.input.path set from storage vdp_remake: temporary.data.value.id
data modify storage vdp_remake: w.input.redirected_from append from storage vdp_remake: temporary.data.input.path
data modify storage vdp_remake: frames append from storage vdp_remake: w
function vdp_remake:v_reload/confirm_tags_function/main
data remove storage vdp_remake: frames[-1]
data modify storage vdp_remake: temporary set from storage vdp_remake: w
function vdp_remake:__frame__/load

execute if data storage vdp_remake: temporary.output{success:0b} run function vdp_remake:v_reload/confirm_tags_function/missing_reference
data modify storage vdp_remake: w.data.child_values set from storage vdp_remake: temporary.output.value
data modify storage vdp_remake: w.data.child_logs set from storage vdp_remake: temporary.output.logs
function vdp_remake:v_reload/confirm_tags_function/tag_each
