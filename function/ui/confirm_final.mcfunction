$data modify storage mc_fs: ui.view.commands."$(token)37" set value {op:"delete"}
function mc_fs:ui/persist with storage mc_fs: ui.owner
function mc_fs:ui/form/confirm_final with storage mc_fs: ui.view
