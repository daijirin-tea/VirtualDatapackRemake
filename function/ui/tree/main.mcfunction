#> mc_fs:ui/tree/main
#
# 展開中の子孫を深さ優先でたどり、表示順の行を返します。
#
# @input storage mc_fs: frames[-1].input: {parent:string,prefix:string}
# @input storage mc_fs: ui.view.opened: {path:string}[]
# @output storage mc_fs: frames[-1].output: TreeRow[]

function mc_fs:__frame__/input
data modify storage mc_fs: w.output set value []
data modify storage mc_fs: w.scores set value [{objective:"mc_fs.success",score:0}]
data modify storage mc_fs: w.data set value {pending:[],offset:0}
data modify storage mc_fs: w.data.filter.parent set from storage mc_fs: w.input.parent
data modify storage mc_fs: w.data.prefix set from storage mc_fs: w.input.prefix

# 親のパスと区切りを除いた位置を階層ごとに求める
execute store result storage mc_fs: w.data.offset int 1 run data get storage mc_fs: w.input.parent
execute unless data storage mc_fs: w.input{parent:""} run data modify storage mc_fs: w.data.offset set compute default integer {type:"add",inputs:[{type:"storage",storage:"mc_fs:",path:"w.data.offset"},1]}
function mc_fs:ui/tree/children with storage mc_fs: w.data
execute if data storage mc_fs: w.data.pending[0] run function mc_fs:ui/tree/each

function mc_fs:__frame__/output
