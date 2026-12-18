data modify storage mc_fs: ui.line set from storage mc_fs: ui.view.rows[3]
$data modify storage mc_fs: ui.line.code set value $(token)13
$data modify storage mc_fs: ui.line.toggle set value $(token)23
function mc_fs:ui/row/render
