#> mc_fs:ui/directory/main
#
# 指定ディレクトリの先頭ページを表示します。
#
# @input storage mc_fs: ui.view.key: {path:string}
# @output storage mc_fs: sessions: compound[]

data modify storage mc_fs: frames append value {}
data modify storage mc_fs: frames[-1].input set from storage mc_fs: ui.view.key
function mc_fs:list/main
data modify storage mc_fs: ui.view.remaining set from storage mc_fs: frames[-1].output.paths
data remove storage mc_fs: frames[-1]

function mc_fs:ui/page
