data modify storage mc_fs: ui.line set from storage mc_fs: ui.view.rows[8]
$data modify storage mc_fs: ui.line.code set value $(token)40
$data modify storage mc_fs: ui.line.toggle set value $(token)50
function mc_fs:ui/row/render
