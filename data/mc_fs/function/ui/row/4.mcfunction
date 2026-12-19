data modify storage mc_fs: ui.line set from storage mc_fs: ui.view.rows[4]
$data modify storage mc_fs: ui.line.code set value $(token)14
$data modify storage mc_fs: ui.line.toggle set value $(token)24
function mc_fs:ui/row/render
