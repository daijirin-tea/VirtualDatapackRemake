$execute unless data storage mc_fs: ui.view.rows[$(index)] run return 0
$data modify storage mc_fs: ui.view.key.path set from storage mc_fs: ui.view.rows[$(index)]
function mc_fs:ui/show
