#> mc_fs:ui/path/main
#
# 現在地から親をたどり、見出し用の部品と移動先を組み立てます。
#
# @input storage mc_fs: frames[-1].input: {key:{path:string},token:int}
# @output storage mc_fs: frames[-1].output: compound[]
# @output storage mc_fs: ui.view.commands: compound

function mc_fs:__frame__/input
data modify storage mc_fs: w.output set value []
data modify storage mc_fs: w.data.key set from storage mc_fs: w.input.key
function mc_fs:ui/path/start with storage mc_fs: w.input
execute unless data storage mc_fs: w.data.key{path:""} run function mc_fs:ui/path/step with storage mc_fs: w.data
function mc_fs:ui/path/root with storage mc_fs: w.input
# 先頭要素のクリック操作が末尾のファイル名に継承されないようにする
data modify storage mc_fs: w.output prepend value {text:""}
function mc_fs:__frame__/output
