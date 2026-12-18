function mc_fs:ui/change/main
execute if data storage mc_fs: ui.result{ok:1b} run data modify storage mc_fs: ui.view.key.path set from storage mc_fs: ui.view.parent
function mc_fs:ui/result
