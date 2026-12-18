#> vdp_remake:mcfunction/1_to_2/main
#
# \ + 改行 を削除
#
# @input storage vdp_remake: frames[-1].input: string[]
# @output storage vdp_remake: frames[-1].output: {error:1b} | {error:0b,result:string[]}

function vdp_remake:__frame__/input
data modify storage vdp_remake: w.data.input set from storage vdp_remake: w.input

scoreboard players set $vdp_remake vdp_remake.error 0
data modify storage vdp_remake: w.data.input_copy set from storage vdp_remake: w.data.input
data modify storage vdp_remake: w.data.output_list set value []

function vdp_remake:mcfunction/1_to_2/each
execute if score $vdp_remake vdp_remake.error matches 1 run return run function vdp_remake:mcfunction/1_to_2/return_error

data modify storage vdp_remake: w.data.output set value {error:0b}
data modify storage vdp_remake: w.data.output.result set from storage vdp_remake: w.data.output_list

data modify storage vdp_remake: w.output set from storage vdp_remake: w.data.output
function vdp_remake:__frame__/output
function vdp_remake:reset_score
