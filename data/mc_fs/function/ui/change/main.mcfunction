#> mc_fs:ui/change/main
#
# 選択中の項目の変更結果を取得します。
#
# @input storage mc_fs: ui.view.key: {path:string}
# @input storage mc_fs: ui.request: compound
# @output storage mc_fs: ui.result: compound

data modify storage mc_fs: frames append value {}
data modify storage mc_fs: frames[-1].input set from storage mc_fs: ui.view.key
execute if data storage mc_fs: ui.request{op:"delete"} run function mc_fs:delete/main
execute if data storage mc_fs: ui.request{op:"save"} run function mc_fs:ui/write
data modify storage mc_fs: ui.result set from storage mc_fs: frames[-1].output
data remove storage mc_fs: frames[-1]
