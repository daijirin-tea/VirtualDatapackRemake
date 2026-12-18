#> vdp_remake:mcfunction/split_function/debug_function/main
#
# debug function の引数を分解します。
#
# @input storage vdp_remake: w.data.input: string
# @output storage vdp_remake: w.data.output: FourOutputNormalValue

data modify storage vdp_remake: w.data.input_content set string storage vdp_remake: w.data.input 15

data modify storage vdp_remake: w.data.output set value [{type:"debug_function"}]
data modify storage vdp_remake: w.data.output[0].path set from storage vdp_remake: w.data.input_content

data modify storage vdp_remake: w.output set from storage vdp_remake: w.data.output
function vdp_remake:__frame__/output
function vdp_remake:reset_score
