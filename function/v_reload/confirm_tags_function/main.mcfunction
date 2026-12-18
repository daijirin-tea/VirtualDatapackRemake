#> vdp_remake:v_reload/confirm_tags_function/main
#
# loaded.tags_function.oneをもとにtags_functionを確定させる
#
# @input storage vdp_remake: frames[-1].input: {path:string,redirected_from:{path:string}[]}
# @output storage vdp_remake: frames[-1].output: {success:(0b | 1b),logs:string[],value:string[]}

function vdp_remake:__frame__/input
data modify storage vdp_remake: w.data.input set from storage vdp_remake: w.input

data modify storage vdp_remake: w.data.duplication_checker set value {}
data modify storage vdp_remake: w.data.output set value {logs:[],value:[],success:1b}
data modify storage vdp_remake: w.data.message set value []
data modify storage vdp_remake: w.data.message append value "関数タグ "
data modify storage vdp_remake: w.data.message append string storage vdp_remake: w.data.input.path 1
data modify storage vdp_remake: w.data.message append value " の参照先が見つかりません。"

data remove storage vdp_remake: w.data.values
scoreboard players set $vdp_remake vdp_remake.continue 1
function vdp_remake:v_reload/confirm_tags_function/is_already_exist with storage vdp_remake: w.data.input
execute if score $vdp_remake vdp_remake.continue matches 0 run return run function vdp_remake:v_reload/confirm_tags_function/return

execute unless data storage vdp_remake: w.data.values run return run function vdp_remake:v_reload/confirm_tags_function/return_fail_without_message

function vdp_remake:v_reload/confirm_tags_function/each
execute if score $vdp_remake vdp_remake.continue matches 0 run return run function vdp_remake:v_reload/confirm_tags_function/return_fail

function vdp_remake:v_reload/confirm_tags_function/write with storage vdp_remake: w.data.input

data modify storage vdp_remake: w.output set from storage vdp_remake: w.data.output
function vdp_remake:__frame__/output
function vdp_remake:reset_score
