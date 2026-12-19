$execute if data storage mc_fs: ui.view.parent run tellraw @s {text:"[コピー]",color:"aqua",click_event:{action:"run_command",command:"trigger mc_fs.ui set $(token)30"}}
$execute if data storage mc_fs: ui.view.rows if data storage mc_fs: ui.view.clip run tellraw @s [{text:"[貼り付け] ",color:"green",click_event:{action:"run_command",command:"trigger mc_fs.ui set $(token)31"}},{nbt:"ui.view.clip.name",storage:"mc_fs:",interpret:1b,color:"white"}]
$execute if data storage mc_fs: ui.view.clip run tellraw @s {text:"[コピーを解除]",color:"gray",click_event:{action:"run_command",command:"trigger mc_fs.ui set $(token)32"}}
function mc_fs:ui/shell/buttons with storage mc_fs: ui.view
