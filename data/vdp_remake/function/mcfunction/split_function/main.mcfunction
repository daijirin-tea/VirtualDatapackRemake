#> vdp_remake:mcfunction/split_function/main
#
# 関数呼び出し部分を分割
#
# type FourOutputNormalValue = (string | {
#   type: "function",
#   path: string,
#   arguments_compound?: string,
#   arguments_path?: string
# } | {
#   type: "schedule_function",
#   path: string,
#   tick: int,
#   append: 0b | 1b
# } | {
#   type: "schedule_clear",
#   path: string
# } | {
#   type: "debug_function",
#   path: string
# } | {
#   type: "execute_if_unless",
#   path: string
# })[]
# @input storage vdp_remake: frames[-1].input: string
# @output storage vdp_remake: frames[-1].output: FourOutputNormalValue

function vdp_remake:__frame__/input
data modify storage vdp_remake: w.data.input set from storage vdp_remake: w.input

data modify storage vdp_remake: w.data.input_head set string storage vdp_remake: w.data.input 0 18
execute if data storage vdp_remake: w.data{input_head:"schedule function "} run return run function vdp_remake:mcfunction/split_function/schedule_function/main

data modify storage vdp_remake: w.data.input_head set string storage vdp_remake: w.data.input 0 15
execute if data storage vdp_remake: w.data{input_head:"schedule clear "} run return run function vdp_remake:mcfunction/split_function/schedule_clear/main

data modify storage vdp_remake: w.data.input_head set string storage vdp_remake: w.data.input 0 9
execute if data storage vdp_remake: w.data{input_head:"function "} run return run function vdp_remake:mcfunction/split_function/function/main

data modify storage vdp_remake: w.data.input_head set string storage vdp_remake: w.data.input 0 15
execute if data storage vdp_remake: w.data{input_head:"debug function "} run return run function vdp_remake:mcfunction/split_function/debug_function/main

data modify storage vdp_remake: w.data.input_head set string storage vdp_remake: w.data.input 0 11
execute if data storage vdp_remake: w.data{input_head:"return run "} run return run function vdp_remake:mcfunction/split_function/return_run/main

data modify storage vdp_remake: w.data.input_head set string storage vdp_remake: w.data.input 0 8
execute if data storage vdp_remake: w.data{input_head:"execute "} run return run function vdp_remake:mcfunction/split_function/execute/main

data modify storage vdp_remake: w.data.output set value []
data modify storage vdp_remake: w.data.output append from storage vdp_remake: w.data.input

data modify storage vdp_remake: w.output set from storage vdp_remake: w.data.output
function vdp_remake:__frame__/output
function vdp_remake:reset_score
