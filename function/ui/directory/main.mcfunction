#> mc_fs:ui/directory/main
#
# 指定ディレクトリの先頭ページを表示します。
#
# @input storage mc_fs: ui.view.key: {path:string}
# @output storage mc_fs: sessions: compound

data modify storage mc_fs: frames append value {input:{prefix:""}}
data modify storage mc_fs: frames[-1].input.parent set from storage mc_fs: ui.view.key.path
function mc_fs:ui/tree/main
data modify storage mc_fs: ui.view.remaining set from storage mc_fs: frames[-1].output
data remove storage mc_fs: frames[-1]

data modify storage mc_fs: ui.view.previous set value []
function mc_fs:ui/page
