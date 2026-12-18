function vdp_remake:__frame__/store
data modify storage vdp_remake: temporary set from storage vdp_remake: w
data modify storage vdp_remake: w set value {}
data modify storage vdp_remake: w.input set from storage vdp_remake: temporary.data.item.value
data modify storage vdp_remake: frames append from storage vdp_remake: w
function vdp_remake:mcfunction/0_to_1/main
data remove storage vdp_remake: frames[-1]
data modify storage vdp_remake: temporary set from storage vdp_remake: w
function vdp_remake:__frame__/load

execute if data storage vdp_remake: temporary.output{error:1b} run return run function vdp_remake:v_reload/function_process/mcfunction_load_fail with storage vdp_remake: w.data
data modify storage vdp_remake: w.data.one_value set from storage vdp_remake: temporary.output.result


function vdp_remake:__frame__/store
data modify storage vdp_remake: temporary set from storage vdp_remake: w
data modify storage vdp_remake: w set value {}
data modify storage vdp_remake: w.input set from storage vdp_remake: temporary.data.one_value
data modify storage vdp_remake: frames append from storage vdp_remake: w
function vdp_remake:mcfunction/1_to_2/main
data remove storage vdp_remake: frames[-1]
data modify storage vdp_remake: temporary set from storage vdp_remake: w
function vdp_remake:__frame__/load

execute if data storage vdp_remake: temporary.output{error:1b} run return run function vdp_remake:v_reload/function_process/mcfunction_load_fail with storage vdp_remake: w.data
data modify storage vdp_remake: w.data.two_value set from storage vdp_remake: temporary.output.result


function vdp_remake:__frame__/store
data modify storage vdp_remake: temporary set from storage vdp_remake: w
data modify storage vdp_remake: w set value {}
data modify storage vdp_remake: w.input set from storage vdp_remake: temporary.data.two_value
data modify storage vdp_remake: frames append from storage vdp_remake: w
function vdp_remake:mcfunction/2_to_3/main
data remove storage vdp_remake: frames[-1]
data modify storage vdp_remake: temporary set from storage vdp_remake: w
function vdp_remake:__frame__/load

execute if data storage vdp_remake: temporary.output{error:1b} run return run function vdp_remake:v_reload/function_process/mcfunction_load_fail with storage vdp_remake: w.data
data modify storage vdp_remake: w.data.three_value set from storage vdp_remake: temporary.output.result


function vdp_remake:__frame__/store
data modify storage vdp_remake: temporary set from storage vdp_remake: w
data modify storage vdp_remake: w set value {}
data modify storage vdp_remake: w.input set from storage vdp_remake: temporary.data.three_value
data modify storage vdp_remake: frames append from storage vdp_remake: w
function vdp_remake:mcfunction/3_to_4/main
data remove storage vdp_remake: frames[-1]
data modify storage vdp_remake: temporary set from storage vdp_remake: w
function vdp_remake:__frame__/load

execute if data storage vdp_remake: temporary.output{error:1b} run return run function vdp_remake:v_reload/function_process/mcfunction_load_fail with storage vdp_remake: w.data
data modify storage vdp_remake: w.data.four_value set from storage vdp_remake: temporary.output.result

$data modify storage vdp_remake: loaded.function.four[{path:"$(path)"}].base_value set from storage vdp_remake: w.data.item.value
$data modify storage vdp_remake: loaded.function.four[{path:"$(path)"}].value set from storage vdp_remake: w.data.four_value
