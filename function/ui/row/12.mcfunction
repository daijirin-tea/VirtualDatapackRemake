data modify storage mc_fs: ui.line set from storage mc_fs: ui.view.rows[12]
$data modify storage mc_fs: ui.line.code set value $(token)44
$data modify storage mc_fs: ui.line.toggle set value $(token)54
function mc_fs:ui/row/render
