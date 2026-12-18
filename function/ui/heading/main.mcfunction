#> mc_fs:ui/heading/main
#
# 画面の操作表を保存する前に見出しを準備します。
#
# @input storage mc_fs: ui.view: Session
# @output storage mc_fs: ui.heading: compound[]

data modify storage mc_fs: frames append value {}
data modify storage mc_fs: frames[-1].input.key set from storage mc_fs: ui.view.key
data modify storage mc_fs: frames[-1].input.token set from storage mc_fs: ui.view.token
function mc_fs:ui/path/main
data modify storage mc_fs: ui.heading set from storage mc_fs: frames[-1].output
data remove storage mc_fs: frames[-1]
