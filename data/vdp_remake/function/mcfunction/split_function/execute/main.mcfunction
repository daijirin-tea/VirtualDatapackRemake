#> vdp_remake:mcfunction/split_function/execute/main
#
# execute の引数を分解します。
#
# @input storage vdp_remake: w.data.input: string
# @output storage vdp_remake: w.data.output: FourOutputNormalValue

data modify storage vdp_remake: w.data.input_content set string storage vdp_remake: w.data.input 8

function vdp_remake:__frame__/store
data modify storage vdp_remake: temporary set from storage vdp_remake: w
data modify storage vdp_remake: w set value {}
data modify storage vdp_remake: w.input set from storage vdp_remake: temporary.data.input_content
data modify storage vdp_remake: frames append from storage vdp_remake: w
function vdp_remake:mcfunction/split_arguments/main
data remove storage vdp_remake: frames[-1]
data modify storage vdp_remake: temporary set from storage vdp_remake: w
function vdp_remake:__frame__/load
data modify storage vdp_remake: w.data.split_result set from storage vdp_remake: temporary.output

data modify storage vdp_remake: w.data.output_item_list set value ["execute"," "]
data modify storage vdp_remake: w.data.output_list set value []

function vdp_remake:mcfunction/split_function/execute/each

data modify storage vdp_remake: w.output set from storage vdp_remake: w.data.output
function vdp_remake:__frame__/output
function vdp_remake:reset_score
