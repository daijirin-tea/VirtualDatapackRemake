#> mc_fs:ui/remove/main
#
# 確認した項目と子孫を末端から削除します。
#
# @input storage mc_fs: ui.walk.visited: string[]
# @output storage mc_fs: ui.result: {ok:1b}

function mc_fs:ui/remove/each
data modify storage mc_fs: ui.result set value {ok:1b}
data modify storage mc_fs: ui.view.key.path set from storage mc_fs: ui.view.parent
function mc_fs:ui/result
