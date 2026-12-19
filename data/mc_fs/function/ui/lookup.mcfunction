$execute unless data storage mc_fs: entries[$(key)] run return run function mc_fs:ui/open/main
$data modify storage mc_fs: ui.view.parent set from storage mc_fs: entries[$(key)].parent
$execute if data storage mc_fs: entries[$(key)].content run return run function mc_fs:ui/file/main
function mc_fs:ui/directory/main
