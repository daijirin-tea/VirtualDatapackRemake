#> vdp_remake:mcfunction/insert_function/main
#
# 関数部分の代入
#
# @input storage vdp_remake: frames[-1].input: FourOutputNormalValue
# @output storage vdp_remake: frames[-1].output: {type:"normal",can_execute_after_return:0b|1b,value:string}[]

function vdp_remake:__frame__/input
data modify storage vdp_remake: w.data.input set from storage vdp_remake: w.input

data modify storage vdp_remake: w.data.output_list set value []

data modify storage vdp_remake: w.data.line_list set value []
data modify storage vdp_remake: w.data.function_context_list set value ["["]
data modify storage vdp_remake: w.data.line_value_copy set from storage vdp_remake: w.data.input
function vdp_remake:mcfunction/insert_function/line_value_each
data modify storage vdp_remake: w.data.function_context_list append value "]"

# function_context
execute if score $vdp_remake vdp_remake.common matches 1 run function vdp_remake:mcfunction/insert_function/append_function_context

# line_listの結合
data modify storage vdp_remake: util set value {}
data modify storage vdp_remake: util.input set from storage vdp_remake: w.data.line_list
data modify storage nbt_util: frames append from storage vdp_remake: util
function nbt_util:string/join/main
data modify storage vdp_remake: util set from storage nbt_util: frames[-1]
data remove storage nbt_util: frames[-1]

data modify storage vdp_remake: w.data.new_line set value {type:"normal",can_execute_after_return:0b}
data modify storage vdp_remake: w.data.new_line.value set from storage vdp_remake: util.output
data modify storage vdp_remake: w.data.output_list append from storage vdp_remake: w.data.new_line

# function_contextの後片付け
execute if score $vdp_remake vdp_remake.common matches 1 run data modify storage vdp_remake: w.data.output_list append value {type:"normal",can_execute_after_return:1b,value:"data remove storage vdp_remake: function_context[-1]"}

data modify storage vdp_remake: w.output set from storage vdp_remake: w.data.output_list
function vdp_remake:__frame__/output
function vdp_remake:reset_score
