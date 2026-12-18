data modify storage mc_fs: ui.line set from storage mc_fs: ui.view.rows[0]
$data modify storage mc_fs: ui.line.code set value $(token)10
$data modify storage mc_fs: ui.line.toggle set value $(token)20
function mc_fs:ui/row/render
