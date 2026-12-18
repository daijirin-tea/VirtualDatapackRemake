#> vdp_remake:mcfunction/may_include_function/return/main
#
# return の後に関数が続く可能性を判定します。
#
# @input storage vdp_remake: w.data.input_content: string
# @output storage vdp_remake: w.data.output: byte

execute if data storage vdp_remake: w.data{input_content:""} run return run data modify storage vdp_remake: w.data.output set value 1b

execute unless data storage vdp_remake: w.data{input_content:" run"} run return run data modify storage vdp_remake: w.data.output set value 0b

data modify storage vdp_remake: w.data.input_content set string storage vdp_remake: w.data.input_content 4
execute if data storage vdp_remake: w.data{input_content:""} run return run data modify storage vdp_remake: w.data.output set value 1b

data modify storage vdp_remake: w.data.input_content set string storage vdp_remake: w.data.input_content 1

function vdp_remake:__frame__/store
data modify storage vdp_remake: temporary set from storage vdp_remake: w
data modify storage vdp_remake: w set value {}
data modify storage vdp_remake: w.input set from storage vdp_remake: temporary.data.input_content
data modify storage vdp_remake: frames append from storage vdp_remake: w
function vdp_remake:mcfunction/may_include_function/main
data remove storage vdp_remake: frames[-1]
data modify storage vdp_remake: temporary set from storage vdp_remake: w
function vdp_remake:__frame__/load
data modify storage vdp_remake: w.data.output set from storage vdp_remake: temporary.output
