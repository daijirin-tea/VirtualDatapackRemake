$data modify storage mc_fs: ui.line set value {code:$(token)13,branch:" └ ",color:"white"}
execute if data storage mc_fs: ui.view.rows[4] run data modify storage mc_fs: ui.line.branch set value " ├ "
data modify storage mc_fs: ui.line.key.path set from storage mc_fs: ui.view.rows[3]
function mc_fs:ui/row/render with storage mc_fs: ui.line
