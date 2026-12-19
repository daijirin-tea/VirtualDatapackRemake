$data modify storage mc_fs: ui.view set from storage mc_fs: sessions."$(uuid)"
execute unless data storage mc_fs: ui.view.key run return 0
scoreboard players enable @s mc_fs.ui
$data modify storage mc_fs: ui.request set from storage mc_fs: ui.view.commands."$(code)"
execute unless data storage mc_fs: ui.request run return run title @s actionbar {text:"最新の画面から選択してください",color:"yellow"}
function mc_fs:ui/route
