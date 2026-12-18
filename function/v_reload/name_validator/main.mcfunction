#> vdp_remake:v_reload/name_validator/main
#
# ファイル名やディレクトリ名として妥当かを判断します
#
# @input storage vdp_remake: frames[-1].input: string
# @output storage vdp_remake: frames[-1].output: 0b | 1b

function vdp_remake:__frame__/input
data modify storage vdp_remake: w.data.input set from storage vdp_remake: w.input

scoreboard players set $vdp_remake vdp_remake.error 0

data modify storage vdp_remake: w.data.input_copy set from storage vdp_remake: w.data.input
function vdp_remake:v_reload/name_validator/each

execute if score $vdp_remake vdp_remake.error matches 0 run data modify storage vdp_remake: w.data.output set value 1b
execute if score $vdp_remake vdp_remake.error matches 1 run data modify storage vdp_remake: w.data.output set value 0b

data modify storage vdp_remake: w.output set from storage vdp_remake: w.data.output
function vdp_remake:__frame__/output
function vdp_remake:reset_score
