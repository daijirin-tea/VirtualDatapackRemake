# 一覧の行番号は表示中のページだけで有効
data remove storage mc_fs: ui.view.rows
data remove storage mc_fs: ui.view.remaining
data remove storage mc_fs: ui.view.previous
data remove storage mc_fs: ui.view.parent
function mc_fs:ui/lookup with storage mc_fs: ui.view
