#> vdp_remake:mcfunction/may_include_function/main
#
# 後ろに何かが追加される場合、関数を含み得るか
#
# @input storage vdp_remake: frames[-1].input: string
# @output storage vdp_remake: frames[-1].output: 0b | 1b

function vdp_remake:__frame__/input
data modify storage vdp_remake: w.data.input set from storage vdp_remake: w.input

execute if data storage vdp_remake: w.data{input:""} run return run function vdp_remake:mcfunction/may_include_function/return_1

data modify storage vdp_remake: w.data.input_head set string storage vdp_remake: w.data.input 0 8
execute if data storage vdp_remake: w.data{input_head:"schedule"} run return run function vdp_remake:mcfunction/may_include_function/schedule

data modify storage vdp_remake: w.data.input_head set string storage vdp_remake: w.data.input 0 8
execute if data storage vdp_remake: w.data{input_head:"function"} run return run function vdp_remake:mcfunction/may_include_function/function

data modify storage vdp_remake: w.data.input_head set string storage vdp_remake: w.data.input 0 5
execute if data storage vdp_remake: w.data{input_head:"debug"} run return run function vdp_remake:mcfunction/may_include_function/debug

data modify storage vdp_remake: w.data.input_head set string storage vdp_remake: w.data.input 0 6
execute if data storage vdp_remake: w.data{input_head:"return"} run return run function vdp_remake:mcfunction/may_include_function/return

data modify storage vdp_remake: w.data.input_head set string storage vdp_remake: w.data.input 0 7
execute if data storage vdp_remake: w.data{input_head:"execute"} run return run function vdp_remake:mcfunction/may_include_function/execute

data modify storage vdp_remake: w.data.output set value 0b

data modify storage vdp_remake: w.output set from storage vdp_remake: w.data.output
function vdp_remake:__frame__/output
function vdp_remake:reset_score
