#> vdp_remake:mcfunction/3_to_4/main
#
# 関数部分の分離
#
# type ThreeOutput = ({
#   type: "normal",
#   value: string
# } | {
#   type: "macro",
#   value: (string | {name:string})[]
# })[]
# type FourOutput = ({
#   type: "normal",
#   function: 0b,
#   value: string
# } | {
#   type: "normal",
#   function: 1b,
#   value: FourOutputNormalValue
# } | {
#   type: "macro",
#   function: 0b | 1b,
#   value: (string | {name:string})[]
# })[]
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
#   path:string
# } | {
#   type: "debug_function",
#   path:string
# } | {
#   type: "execute_if_unless_function",
#   path:string
# })[]
# @input storage vdp_remake: frames[-1].input: ThreeOutput
# @output storage vdp_remake: frames[-1].output: {error:0b,result:FourOutput}

function vdp_remake:__frame__/input
data modify storage vdp_remake: w.data.input set from storage vdp_remake: w.input

data modify storage vdp_remake: w.data.output_list set value []
data modify storage vdp_remake: w.data.input_copy set from storage vdp_remake: w.data.input
function vdp_remake:mcfunction/3_to_4/each

data modify storage vdp_remake: w.data.output set value {error:0b}
data modify storage vdp_remake: w.data.output.result set from storage vdp_remake: w.data.output_list

data modify storage vdp_remake: w.output set from storage vdp_remake: w.data.output
function vdp_remake:__frame__/output
function vdp_remake:reset_score
