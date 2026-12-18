#> vdp_remake:fs/main
#
# mc_fs のディレクトリを解析用の項目一覧に変換します。
#
# @input storage vdp_remake: frames[-1].input: {path:string}
# @output storage vdp_remake: frames[-1].output: Item[]

function vdp_remake:__frame__/input
data modify storage vdp_remake: w.output set value []
data modify storage vdp_remake: w.data set value {}

# ルートが既にある場合は内容を変更しない
data modify storage mc_fs: frames append value {}
data modify storage mc_fs: frames[-1].input set from storage vdp_remake: w.input
function mc_fs:list/main
execute if data storage vdp_remake: w.input{path:"datapacks"} if data storage mc_fs: frames[-1].output{error:"not_found"} run function vdp_remake:fs/init
execute unless data storage mc_fs: frames[-1].output{ok:1b} run data modify storage vdp_remake: fs_error set value "datapacks/ を読み込めません。ディレクトリか確認してください。"
data modify storage vdp_remake: w.data.paths set from storage mc_fs: frames[-1].output.paths
data remove storage mc_fs: frames[-1]

execute store result storage vdp_remake: w.data.offset int 1 run data get storage vdp_remake: w.input.path
data modify storage vdp_remake: w.data.offset set compute default integer {type:"add",inputs:[{type:"storage",storage:"vdp_remake:",path:"w.data.offset"},1]}
execute if data storage vdp_remake: w.data.paths[0] run function vdp_remake:fs/each
function vdp_remake:__frame__/output
