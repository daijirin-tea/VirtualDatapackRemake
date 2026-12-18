execute if data storage mc_fs: ui.result{ok:1b} run title @s actionbar {text:"変更を保存しました。",color:"green"}
execute unless data storage mc_fs: ui.result{ok:1b} run title @s actionbar [{text:"操作できませんでした。",color:"red"},{storage:"mc_fs:",nbt:"ui.result.error"}]
function mc_fs:ui/show
