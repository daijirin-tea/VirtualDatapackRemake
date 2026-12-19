data modify storage mc_fs: ui.line set from storage mc_fs: ui.view.rows[6]
$data modify storage mc_fs: ui.line.code set value $(token)16
$data modify storage mc_fs: ui.line.toggle set value $(token)26
function mc_fs:ui/row/render
