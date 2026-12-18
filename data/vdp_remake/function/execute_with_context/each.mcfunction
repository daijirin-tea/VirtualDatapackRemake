data remove storage vdp_remake: w.data.line
execute store success score $vdp_remake vdp_remake.success run data modify storage vdp_remake: w.data.line set from storage vdp_remake: w.data.five_copy[0]
execute if score $vdp_remake vdp_remake.success matches 0 run return 1
data remove storage vdp_remake: w.data.five_copy[0]

execute if data storage vdp_remake: w.data.line{type:"normal"} run data modify storage vdp_remake: w.data.final_list append from storage vdp_remake: w.data.line
execute if data storage vdp_remake: w.data.line{type:"normal"} run return run function vdp_remake:execute_with_context/each

data modify storage vdp_remake: w.data.line_list set value []
data modify storage vdp_remake: w.data.line_value_copy set from storage vdp_remake: w.data.line.value
function vdp_remake:execute_with_context/macro_each
execute if score $vdp_remake vdp_remake.continue matches 0 run return 1

data modify storage vdp_remake: util set value {}
data modify storage vdp_remake: util.input set from storage vdp_remake: w.data.line_list
data modify storage nbt_util: frames append from storage vdp_remake: util
function nbt_util:string/join/main
data modify storage vdp_remake: util set from storage nbt_util: frames[-1]
data remove storage nbt_util: frames[-1]

scoreboard players set $vdp_remake vdp_remake.continue 0
data modify storage vdp_remake: w.data.macro_line set from storage vdp_remake: util.output
function vdp_remake:execute_with_context/syntax_check with storage vdp_remake: w.data
execute if score $vdp_remake vdp_remake.continue matches 0 run return 1

data modify storage vdp_remake: w.data.final_line set value {type:"normal",can_execute_after_return:0b}
data modify storage vdp_remake: w.data.final_line.value set from storage vdp_remake: w.data.macro_line
execute if data storage vdp_remake: w.data.line{function:0b} run data modify storage vdp_remake: w.data.final_list append from storage vdp_remake: w.data.final_line
execute if data storage vdp_remake: w.data.line{function:0b} run return run function vdp_remake:execute_with_context/each

function vdp_remake:__frame__/store
data modify storage vdp_remake: temporary set from storage vdp_remake: w
data modify storage vdp_remake: w set value {}
data modify storage vdp_remake: w.input set from storage vdp_remake: temporary.data.macro_line
data modify storage vdp_remake: frames append from storage vdp_remake: w
function vdp_remake:mcfunction/split_function/main
data remove storage vdp_remake: frames[-1]
data modify storage vdp_remake: temporary set from storage vdp_remake: w
function vdp_remake:__frame__/load

data modify storage vdp_remake: w.data.split_line set from storage vdp_remake: temporary.output

function vdp_remake:__frame__/store
data modify storage vdp_remake: temporary set from storage vdp_remake: w
data modify storage vdp_remake: w set value {}
data modify storage vdp_remake: w.input set from storage vdp_remake: temporary.data.split_line
data modify storage vdp_remake: frames append from storage vdp_remake: w
function vdp_remake:mcfunction/insert_function/main
data remove storage vdp_remake: frames[-1]
data modify storage vdp_remake: temporary set from storage vdp_remake: w
function vdp_remake:__frame__/load

data modify storage vdp_remake: w.data.final_list append from storage vdp_remake: temporary.output[0]
data modify storage vdp_remake: w.data.final_list append from storage vdp_remake: temporary.output[1]
data modify storage vdp_remake: w.data.final_list append from storage vdp_remake: temporary.output[2]

function vdp_remake:execute_with_context/each
