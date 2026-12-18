#> vdp_remake:mcfunction/0_to_1/main
#
# 行頭、行末の空白の削除
#
# @input storage vdp_remake: frames[-1].input: string
# @output storage vdp_remake: frames[-1].output: {error:0b,result:string[]}

function vdp_remake:__frame__/input
data modify storage vdp_remake: w.data.input set from storage vdp_remake: w.input

data modify storage vdp_remake: w.data.input_copy set from storage vdp_remake: w.data.input
data modify storage vdp_remake: w.data.lines set value []
scoreboard players set $vdp_remake vdp_remake.start_index 0
scoreboard players set $vdp_remake vdp_remake.end_index 0
scoreboard players set $vdp_remake vdp_remake.index -1
scoreboard players set $vdp_remake vdp_remake.line_start 1
function vdp_remake:mcfunction/0_to_1/each

execute store result storage vdp_remake: w.data.start_index int 1 run scoreboard players get $vdp_remake vdp_remake.start_index
execute store result storage vdp_remake: w.data.end_index int 1 run scoreboard players get $vdp_remake vdp_remake.end_index
function vdp_remake:mcfunction/0_to_1/lines_append with storage vdp_remake: w.data

data modify storage vdp_remake: w.data.output set value {error:0b}
data modify storage vdp_remake: w.data.output.result set from storage vdp_remake: w.data.lines

data modify storage vdp_remake: w.output set from storage vdp_remake: w.data.output
function vdp_remake:__frame__/output
function vdp_remake:reset_score
