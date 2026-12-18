function mc_fs:ui/header with storage mc_fs: ui.view
$tellraw @s [{text:"[＋ ファイル] ",color:"green",click_event:{action:"run_command",command:'function mc_fs:ui/action {request:{token:$(token),op:"new"}}'}},{text:"[＋ フォルダー] ",color:"green",click_event:{action:"run_command",command:'function mc_fs:ui/action {request:{token:$(token),op:"folder"}}'}}]
execute unless data storage mc_fs: ui.view.rows[0] run tellraw @s {text:"空のフォルダーです",color:"gray"}
execute if data storage mc_fs: ui.view.rows[0] run function mc_fs:ui/row/0 with storage mc_fs: ui.view
execute if data storage mc_fs: ui.view.rows[1] run function mc_fs:ui/row/1 with storage mc_fs: ui.view
execute if data storage mc_fs: ui.view.rows[2] run function mc_fs:ui/row/2 with storage mc_fs: ui.view
execute if data storage mc_fs: ui.view.rows[3] run function mc_fs:ui/row/3 with storage mc_fs: ui.view
execute if data storage mc_fs: ui.view.rows[4] run function mc_fs:ui/row/4 with storage mc_fs: ui.view
execute if data storage mc_fs: ui.view.rows[5] run function mc_fs:ui/row/5 with storage mc_fs: ui.view
execute if data storage mc_fs: ui.view.rows[6] run function mc_fs:ui/row/6 with storage mc_fs: ui.view
execute if data storage mc_fs: ui.view.rows[7] run function mc_fs:ui/row/7 with storage mc_fs: ui.view
$execute if data storage mc_fs: ui.view.remaining[0] run tellraw @s {text:"[次の8件] ",color:"aqua",click_event:{action:"run_command",command:'function mc_fs:ui/action {request:{token:$(token),op:"next"}}'}}
$execute if data storage mc_fs: ui.view.parent unless data storage mc_fs: ui.view.rows[0] run tellraw @s {text:"[空のフォルダーを削除] ",color:"red",click_event:{action:"run_command",command:'function mc_fs:ui/action {request:{token:$(token),op:"confirm"}}'}}
