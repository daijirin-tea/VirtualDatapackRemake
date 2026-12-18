#> vdp_remake:mcfunction/split_function/return_run/main
#
# return run の引数を分解します。
#
# @input storage vdp_remake: w.data.input: string
# @output storage vdp_remake: w.data.output: FourOutputNormalValue

data modify storage vdp_remake: w.data.input_content set string storage vdp_remake: w.data.input 11

function vdp_remake:__frame__/store
data modify storage vdp_remake: temporary set from storage vdp_remake: w
data modify storage vdp_remake: w set value {}
data modify storage vdp_remake: w.input set from storage vdp_remake: temporary.data.input_content
data modify storage vdp_remake: frames append from storage vdp_remake: w
function vdp_remake:mcfunction/split_function/main
data modify storage vdp_remake: temporary set from storage vdp_remake: w
data remove storage vdp_remake: frames[-1]
function vdp_remake:__frame__/load
data modify storage vdp_remake: w.data.output set from storage vdp_remake: temporary.output

data modify storage vdp_remake: w.data.output_first set from storage vdp_remake: w.data.output[0]
execute if data storage vdp_remake: w.data.output[0] unless data storage vdp_remake: w.data.output_first{} run return run function vdp_remake:mcfunction/split_function/return_run/join

data modify storage vdp_remake: w.data.output prepend value "return run "

data modify storage vdp_remake: w.output set from storage vdp_remake: w.data.output
function vdp_remake:__frame__/output
function vdp_remake:reset_score
