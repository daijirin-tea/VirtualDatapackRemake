data modify storage mc_fs: ui.line set from storage mc_fs: ui.view.rows[13]
$data modify storage mc_fs: ui.line.code set value $(token)45
$data modify storage mc_fs: ui.line.toggle set value $(token)55
function mc_fs:ui/row/render
