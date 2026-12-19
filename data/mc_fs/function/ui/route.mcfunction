execute if data storage mc_fs: ui.request{op:"import"} run dialog clear @s
execute if data storage mc_fs: ui.request{op:"cancel_import"} run dialog clear @s
execute if data storage mc_fs: ui.request{op:"confirm_final"} run return run function mc_fs:ui/confirm_final with storage mc_fs: ui.view
execute if data storage mc_fs: ui.request{op:"operations"} run return run function mc_fs:ui/operations with storage mc_fs: ui.view
execute if data storage mc_fs: ui.request{op:"export"} run return run function mc_fs:ui/clipboard/copy/main
execute if data storage mc_fs: ui.request{op:"import_form"} run data modify storage mc_fs: ui.view.placeholder set value "$(bundle)"
execute if data storage mc_fs: ui.request{op:"import_form"} run return run function mc_fs:ui/shell/import with storage mc_fs: ui.view
execute if data storage mc_fs: ui.request{op:"import"} run return run function mc_fs:ui/shell/parse with storage mc_fs: ui.request
execute if data storage mc_fs: ui.view.rows if data storage mc_fs: ui.view.parent run data modify storage mc_fs: ui.suffix set value "/"
execute if data storage mc_fs: ui.request{op:"copy"} run return run function mc_fs:ui/clipboard/copy/main
execute if data storage mc_fs: ui.request{op:"paste"} run return run function mc_fs:ui/clipboard/paste/main
execute if data storage mc_fs: ui.request{op:"clear_clip"} run data remove storage mc_fs: ui.view.clip
# 実行する処理は固定の選択肢から決める
execute if data storage mc_fs: ui.request{op:"jump"} run data modify storage mc_fs: ui.view.key.path set from storage mc_fs: ui.request.path
execute if data storage mc_fs: ui.request{op:"root"} run data modify storage mc_fs: ui.view.key.path set value ""
execute if data storage mc_fs: ui.request{op:"select"} run return run function mc_fs:ui/select with storage mc_fs: ui.request
execute if data storage mc_fs: ui.request{op:"up"} run return run function mc_fs:ui/up
execute if data storage mc_fs: ui.request{op:"next"} run return run function mc_fs:ui/next
execute if data storage mc_fs: ui.request{op:"previous"} run return run function mc_fs:ui/previous
execute if data storage mc_fs: ui.request{op:"toggle"} run return run function mc_fs:ui/toggle with storage mc_fs: ui.request
execute if data storage mc_fs: ui.request{op:"collapse"} run data modify storage mc_fs: ui.view.opened set value []
execute if data storage mc_fs: ui.request{op:"new"} run return run function mc_fs:ui/form/new with storage mc_fs: ui.view
execute if data storage mc_fs: ui.request{op:"folder"} run return run function mc_fs:ui/form/folder with storage mc_fs: ui.view
execute if data storage mc_fs: ui.request{op:"edit"} run return run function mc_fs:ui/edit
execute if data storage mc_fs: ui.request{op:"confirm"} run return run function mc_fs:ui/confirm with storage mc_fs: ui.view
execute if data storage mc_fs: ui.request{op:"create"} run return run function mc_fs:ui/create
execute if data storage mc_fs: ui.request{op:"mkdir"} run return run function mc_fs:ui/create
execute if data storage mc_fs: ui.request{op:"save"} run return run function mc_fs:ui/save
execute if data storage mc_fs: ui.request{op:"delete"} run return run function mc_fs:ui/delete
function mc_fs:ui/show
