data modify storage mc_fs: ui.line set from storage mc_fs: ui.view.rows[5]
$data modify storage mc_fs: ui.line.code set value $(token)15
$data modify storage mc_fs: ui.line.toggle set value $(token)25
function mc_fs:ui/row/render
