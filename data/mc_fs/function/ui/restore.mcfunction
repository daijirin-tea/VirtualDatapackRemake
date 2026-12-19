$data modify storage mc_fs: ui.view set from storage mc_fs: sessions."$(uuid)"
execute store success storage mc_fs: ui.stale byte 1 run data modify storage mc_fs: ui.view.token set from storage mc_fs: ui.request.token
execute if data storage mc_fs: ui{stale:1b} run return run tellraw @s {text:"古い画面です。最新のメニューを使ってください。",color:"yellow"}
execute unless data storage mc_fs: ui.view.key run return 0

function mc_fs:ui/route
