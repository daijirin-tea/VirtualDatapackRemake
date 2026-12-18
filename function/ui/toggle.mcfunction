$data modify storage mc_fs: ui.target set from storage mc_fs: ui.view.rows[$(index)].key
execute unless data storage mc_fs: ui.target run return 0
function mc_fs:ui/flip with storage mc_fs: ui

# 開閉した行の位置が変わらないよう、それより前のページ数を引き継ぐ
data modify storage mc_fs: ui.skip set from storage mc_fs: ui.view.previous
function mc_fs:ui/show
