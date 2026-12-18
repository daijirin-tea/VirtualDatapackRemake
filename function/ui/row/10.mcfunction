data modify storage mc_fs: ui.line set from storage mc_fs: ui.view.rows[10]
$data modify storage mc_fs: ui.line.code set value $(token)42
$data modify storage mc_fs: ui.line.toggle set value $(token)52
function mc_fs:ui/row/render
