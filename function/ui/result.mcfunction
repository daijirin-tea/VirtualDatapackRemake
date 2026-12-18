execute if data storage mc_fs: ui.result{ok:1b} run title @s actionbar {text:"変更を保存しました。",color:"green"}
execute if data storage mc_fs: ui.result{error:"already_exists"} run title @s actionbar {text:"同名の項目があるため追加しませんでした",color:"red"}
execute unless data storage mc_fs: ui.result{ok:1b} unless data storage mc_fs: ui.result{error:"already_exists"} run title @s actionbar [{text:"操作できませんでした。",color:"red"},{storage:"mc_fs:",nbt:"ui.result.error"}]
function mc_fs:ui/show
