data modify storage mc_fs: ui.line set from storage mc_fs: ui.view.rows[11]
$data modify storage mc_fs: ui.line.code set value $(token)43
$data modify storage mc_fs: ui.line.toggle set value $(token)53
function mc_fs:ui/row/render
