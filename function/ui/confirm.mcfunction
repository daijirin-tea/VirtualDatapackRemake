$data modify storage mc_fs: ui.view.commands."$(token)09" set value {op:"delete"}
function mc_fs:ui/persist with storage mc_fs: ui.owner
function mc_fs:ui/form/confirm with storage mc_fs: ui.view
