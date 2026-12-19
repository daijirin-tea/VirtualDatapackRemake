data modify storage mc_fs: ui.line set from storage mc_fs: ui.view.rows[14]
$data modify storage mc_fs: ui.line.code set value $(token)46
$data modify storage mc_fs: ui.line.toggle set value $(token)56
function mc_fs:ui/row/render
