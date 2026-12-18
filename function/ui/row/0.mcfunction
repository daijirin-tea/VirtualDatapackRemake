$data modify storage mc_fs: ui.line set value {code:$(token)10,branch:" └ ",color:"white"}
execute if data storage mc_fs: ui.view.rows[1] run data modify storage mc_fs: ui.line.branch set value " ├ "
data modify storage mc_fs: ui.line.key.path set from storage mc_fs: ui.view.rows[0]
function mc_fs:ui/row/render with storage mc_fs: ui.line
