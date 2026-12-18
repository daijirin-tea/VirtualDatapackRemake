execute if data storage mc_fs: ui.view.remaining[0] run data modify storage mc_fs: ui.line.branch set value " ├ "
# 罫線と名前を一つのクリック範囲にまとめる
$execute unless data storage mc_fs: entries[$(key)].content run data modify storage mc_fs: ui.line.color set value "yellow"
function mc_fs:ui/row/text with storage mc_fs: ui.line
