# 画面で使える操作だけを登録する。削除の実行は確認画面で追加する。
$data modify storage mc_fs: ui.view.commands."$(token)01" set value {op:"root"}
$execute if data storage mc_fs: ui.view.parent run data modify storage mc_fs: ui.view.commands."$(token)02" set value {op:"up"}
$data modify storage mc_fs: ui.view.commands."$(token)03" set value {op:"refresh"}
$execute if data storage mc_fs: ui.view.rows run data modify storage mc_fs: ui.view.commands."$(token)04" set value {op:"new"}
$execute if data storage mc_fs: ui.view.rows run data modify storage mc_fs: ui.view.commands."$(token)05" set value {op:"folder"}
$execute if data storage mc_fs: ui.view.remaining[0] run data modify storage mc_fs: ui.view.commands."$(token)06" set value {op:"next"}
$execute if data storage mc_fs: ui{type:"string"} unless data storage mc_fs: ui.view.rows run data modify storage mc_fs: ui.view.commands."$(token)07" set value {op:"edit"}
$execute if data storage mc_fs: ui.view.parent unless data storage mc_fs: ui.view.rows[0] run data modify storage mc_fs: ui.view.commands."$(token)08" set value {op:"confirm"}
$execute if data storage mc_fs: ui.view.rows[0] run data modify storage mc_fs: ui.view.commands."$(token)10" set value {op:"select",index:0}
$execute if data storage mc_fs: ui.view.rows[1] run data modify storage mc_fs: ui.view.commands."$(token)11" set value {op:"select",index:1}
$execute if data storage mc_fs: ui.view.rows[2] run data modify storage mc_fs: ui.view.commands."$(token)12" set value {op:"select",index:2}
$execute if data storage mc_fs: ui.view.rows[3] run data modify storage mc_fs: ui.view.commands."$(token)13" set value {op:"select",index:3}
$execute if data storage mc_fs: ui.view.rows[4] run data modify storage mc_fs: ui.view.commands."$(token)14" set value {op:"select",index:4}
$execute if data storage mc_fs: ui.view.rows[5] run data modify storage mc_fs: ui.view.commands."$(token)15" set value {op:"select",index:5}
$execute if data storage mc_fs: ui.view.rows[6] run data modify storage mc_fs: ui.view.commands."$(token)16" set value {op:"select",index:6}
$execute if data storage mc_fs: ui.view.rows[7] run data modify storage mc_fs: ui.view.commands."$(token)17" set value {op:"select",index:7}

# フォルダーの開閉は名前による移動とは別の操作にする
$execute if data storage mc_fs: ui.view.rows[0].opened run data modify storage mc_fs: ui.view.commands."$(token)20" set value {op:"toggle",index:0}
$execute if data storage mc_fs: ui.view.rows[1].opened run data modify storage mc_fs: ui.view.commands."$(token)21" set value {op:"toggle",index:1}
$execute if data storage mc_fs: ui.view.rows[2].opened run data modify storage mc_fs: ui.view.commands."$(token)22" set value {op:"toggle",index:2}
$execute if data storage mc_fs: ui.view.rows[3].opened run data modify storage mc_fs: ui.view.commands."$(token)23" set value {op:"toggle",index:3}
$execute if data storage mc_fs: ui.view.rows[4].opened run data modify storage mc_fs: ui.view.commands."$(token)24" set value {op:"toggle",index:4}
$execute if data storage mc_fs: ui.view.rows[5].opened run data modify storage mc_fs: ui.view.commands."$(token)25" set value {op:"toggle",index:5}
$execute if data storage mc_fs: ui.view.rows[6].opened run data modify storage mc_fs: ui.view.commands."$(token)26" set value {op:"toggle",index:6}
$execute if data storage mc_fs: ui.view.rows[7].opened run data modify storage mc_fs: ui.view.commands."$(token)27" set value {op:"toggle",index:7}
$execute if data storage mc_fs: ui.view.previous[0] run data modify storage mc_fs: ui.view.commands."$(token)28" set value {op:"previous"}
$execute if data storage mc_fs: ui.view.opened[0] if data storage mc_fs: ui.view.rows run data modify storage mc_fs: ui.view.commands."$(token)29" set value {op:"collapse"}
