function mc_fs:ui/header

# ルート以外では現在地と末尾の区切りを除いた位置から表示する
execute store result storage mc_fs: ui.offset int 1 run data get storage mc_fs: ui.view.key.path
execute unless data storage mc_fs: ui.view.key{path:""} run data modify storage mc_fs: ui.offset set compute default integer {type:"add",inputs:[{type:"storage",storage:"mc_fs:",path:"ui.offset"},1]}

execute unless data storage mc_fs: ui.view.rows[0] run tellraw @s {text:"空のフォルダーです",color:"gray"}
execute if data storage mc_fs: ui.view.rows[0] run function mc_fs:ui/row/0 with storage mc_fs: ui.view
execute if data storage mc_fs: ui.view.rows[1] run function mc_fs:ui/row/1 with storage mc_fs: ui.view
execute if data storage mc_fs: ui.view.rows[2] run function mc_fs:ui/row/2 with storage mc_fs: ui.view
execute if data storage mc_fs: ui.view.rows[3] run function mc_fs:ui/row/3 with storage mc_fs: ui.view
execute if data storage mc_fs: ui.view.rows[4] run function mc_fs:ui/row/4 with storage mc_fs: ui.view
execute if data storage mc_fs: ui.view.rows[5] run function mc_fs:ui/row/5 with storage mc_fs: ui.view
execute if data storage mc_fs: ui.view.rows[6] run function mc_fs:ui/row/6 with storage mc_fs: ui.view
execute if data storage mc_fs: ui.view.rows[7] run function mc_fs:ui/row/7 with storage mc_fs: ui.view

function mc_fs:ui/navigation with storage mc_fs: ui.view
$execute if data storage mc_fs: ui.view.remaining[0] run tellraw @s {text:"[次の8件] ",color:"aqua",click_event:{action:"run_command",command:'trigger mc_fs.ui set $(token)06'}}
$tellraw @s [{text:"[＋ ファイル] ",color:"green",click_event:{action:"run_command",command:'trigger mc_fs.ui set $(token)04'}},{text:"[＋ フォルダー] ",color:"green",click_event:{action:"run_command",command:'trigger mc_fs.ui set $(token)05'}}]
$execute if data storage mc_fs: ui.view.parent unless data storage mc_fs: ui.view.rows[0] run tellraw @s {text:"[空のフォルダーを削除] ",color:"red",click_event:{action:"run_command",command:'trigger mc_fs.ui set $(token)08'}}
