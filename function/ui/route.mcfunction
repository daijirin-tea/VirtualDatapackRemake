# 実行する処理は固定の選択肢から決める
execute if data storage mc_fs: ui.request{op:"root"} run return run function mc_fs:ui/open/main
execute if data storage mc_fs: ui.request{op:"select"} run return run function mc_fs:ui/select with storage mc_fs: ui.request
execute if data storage mc_fs: ui.request{op:"up"} run return run function mc_fs:ui/up
execute if data storage mc_fs: ui.request{op:"next"} run return run function mc_fs:ui/page
execute if data storage mc_fs: ui.request{op:"new"} run return run function mc_fs:ui/form/new with storage mc_fs: ui.view
execute if data storage mc_fs: ui.request{op:"folder"} run return run function mc_fs:ui/form/folder with storage mc_fs: ui.view
execute if data storage mc_fs: ui.request{op:"edit"} run return run function mc_fs:ui/edit
execute if data storage mc_fs: ui.request{op:"confirm"} run return run function mc_fs:ui/confirm with storage mc_fs: ui.view
execute if data storage mc_fs: ui.request{op:"create"} run return run function mc_fs:ui/create
execute if data storage mc_fs: ui.request{op:"mkdir"} run return run function mc_fs:ui/create
execute if data storage mc_fs: ui.request{op:"save"} run return run function mc_fs:ui/save
execute if data storage mc_fs: ui.request{op:"delete"} run return run function mc_fs:ui/delete
function mc_fs:ui/show
