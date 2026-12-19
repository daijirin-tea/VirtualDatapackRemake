data modify storage mc_fs: ui.line set from storage mc_fs: ui.view.rows[1]
$data modify storage mc_fs: ui.line.code set value $(token)11
$data modify storage mc_fs: ui.line.toggle set value $(token)21
function mc_fs:ui/row/render
