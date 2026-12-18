#> vdp_remake:mcfunction/split_arguments/main
#
# コマンドの引数を分割
#
# @input storage vdp_remake: frames[-1].input: string
# @output storage vdp_remake: frames[-1].output: {argument:string,left:string}[]

function vdp_remake:__frame__/input
data modify storage vdp_remake: w.data.input set from storage vdp_remake: w.input

data modify storage vdp_remake: w.data.input_copy set from storage vdp_remake: w.data.input
scoreboard players set $vdp_remake vdp_remake.start_index 0
scoreboard players set $vdp_remake vdp_remake.index -1
scoreboard players set $vdp_remake vdp_remake.depth 0
data modify storage vdp_remake: w.data.output_list set value []
function vdp_remake:mcfunction/split_arguments/each

execute store result storage vdp_remake: w.data.start_index int 1 run scoreboard players get $vdp_remake vdp_remake.start_index
function vdp_remake:mcfunction/split_arguments/split_final with storage vdp_remake: w.data

data modify storage vdp_remake: w.data.output set from storage vdp_remake: w.data.output_list

data modify storage vdp_remake: w.output set from storage vdp_remake: w.data.output
function vdp_remake:__frame__/output
function vdp_remake:reset_score
