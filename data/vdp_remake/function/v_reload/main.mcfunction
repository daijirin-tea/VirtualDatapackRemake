#> vdp_remake:v_reload/main
#
# `/reload`に対応します
#
# @input storage vdp_remake: frames[-1]: {} - 空のフレーム
# @output storage vdp_remake: frames[-1].output: {logs:string[]}

data remove storage vdp_remake: fs_error
# 再読込時だけ仮想ファイルを解析用ツリーに変換する
data modify storage vdp_remake: frames append value {input:{path:"datapacks"}}
function vdp_remake:fs/main
data modify storage vdp_remake: frames[-2].data.datapacks_copy set from storage vdp_remake: frames[-1].output
data remove storage vdp_remake: frames[-1]
function vdp_remake:__frame__/input
data remove storage vdp_remake: w.data.loaded_copy

data modify storage vdp_remake: w.data.loaded_copy set from storage vdp_remake: loaded
data modify storage vdp_remake: loaded set value {function:{four:[],five:[]},tags_function:{one:[],two:[]}}
data modify storage vdp_remake: w.data.output.logs set value []
execute if data storage vdp_remake: fs_error run data modify storage vdp_remake: w.data.output.logs append from storage vdp_remake: fs_error
scoreboard players set $vdp_remake vdp_remake.zero 0

function vdp_remake:v_reload/datapack

function vdp_remake:v_reload/confirm_tags_function

data modify storage vdp_remake: w.data.four_copy set from storage vdp_remake: loaded.function.four
function vdp_remake:v_reload/4_to_5

data modify storage vdp_remake: w.output set from storage vdp_remake: w.data.output
function vdp_remake:__frame__/output
function vdp_remake:reset_score

data modify storage vdp_remake: function_context append value [{path:"#minecraft:load"}]
function vdp_remake:execute_with_context/main
data remove storage vdp_remake: function_context[-1]
