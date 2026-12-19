data modify storage mc_fs: ui.line set from storage mc_fs: ui.view.rows[7]
$data modify storage mc_fs: ui.line.code set value $(token)17
$data modify storage mc_fs: ui.line.toggle set value $(token)27
function mc_fs:ui/row/render
