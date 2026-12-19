# 画面で使える操作だけを登録する。削除の実行は確認画面で追加する。
$data modify storage mc_fs: ui.view.commands."$(token)01" set value {op:"root"}
$execute if data storage mc_fs: ui.view.parent run data modify storage mc_fs: ui.view.commands."$(token)02" set value {op:"up"}
$data modify storage mc_fs: ui.view.commands."$(token)03" set value {op:"refresh"}
$execute if data storage mc_fs: ui.view.rows run data modify storage mc_fs: ui.view.commands."$(token)04" set value {op:"new"}
$execute if data storage mc_fs: ui.view.rows run data modify storage mc_fs: ui.view.commands."$(token)05" set value {op:"folder"}
$execute if data storage mc_fs: ui.view.remaining[0] run data modify storage mc_fs: ui.view.commands."$(token)06" set value {op:"next"}
$execute if data storage mc_fs: ui{type:"string"} unless data storage mc_fs: ui.view.rows run data modify storage mc_fs: ui.view.commands."$(token)07" set value {op:"edit"}
$execute if data storage mc_fs: ui.view.parent run data modify storage mc_fs: ui.view.commands."$(token)08" set value {op:"confirm"}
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
$execute if data storage mc_fs: ui.view.rows[8] run data modify storage mc_fs: ui.view.commands."$(token)40" set value {op:"select",index:8}
$execute if data storage mc_fs: ui.view.rows[8].opened run data modify storage mc_fs: ui.view.commands."$(token)50" set value {op:"toggle",index:8}
$execute if data storage mc_fs: ui.view.rows[9] run data modify storage mc_fs: ui.view.commands."$(token)41" set value {op:"select",index:9}
$execute if data storage mc_fs: ui.view.rows[9].opened run data modify storage mc_fs: ui.view.commands."$(token)51" set value {op:"toggle",index:9}
$execute if data storage mc_fs: ui.view.rows[10] run data modify storage mc_fs: ui.view.commands."$(token)42" set value {op:"select",index:10}
$execute if data storage mc_fs: ui.view.rows[10].opened run data modify storage mc_fs: ui.view.commands."$(token)52" set value {op:"toggle",index:10}
$execute if data storage mc_fs: ui.view.rows[11] run data modify storage mc_fs: ui.view.commands."$(token)43" set value {op:"select",index:11}
$execute if data storage mc_fs: ui.view.rows[11].opened run data modify storage mc_fs: ui.view.commands."$(token)53" set value {op:"toggle",index:11}
$execute if data storage mc_fs: ui.view.rows[12] run data modify storage mc_fs: ui.view.commands."$(token)44" set value {op:"select",index:12}
$execute if data storage mc_fs: ui.view.rows[12].opened run data modify storage mc_fs: ui.view.commands."$(token)54" set value {op:"toggle",index:12}
$execute if data storage mc_fs: ui.view.rows[13] run data modify storage mc_fs: ui.view.commands."$(token)45" set value {op:"select",index:13}
$execute if data storage mc_fs: ui.view.rows[13].opened run data modify storage mc_fs: ui.view.commands."$(token)55" set value {op:"toggle",index:13}
$execute if data storage mc_fs: ui.view.rows[14] run data modify storage mc_fs: ui.view.commands."$(token)46" set value {op:"select",index:14}
$execute if data storage mc_fs: ui.view.rows[14].opened run data modify storage mc_fs: ui.view.commands."$(token)56" set value {op:"toggle",index:14}
$execute if data storage mc_fs: ui.view.rows[15] run data modify storage mc_fs: ui.view.commands."$(token)47" set value {op:"select",index:15}
$execute if data storage mc_fs: ui.view.rows[15].opened run data modify storage mc_fs: ui.view.commands."$(token)57" set value {op:"toggle",index:15}

$execute if data storage mc_fs: ui.view.parent run data modify storage mc_fs: ui.view.commands."$(token)30" set value {op:"copy"}
$execute if data storage mc_fs: ui.view.rows if data storage mc_fs: ui.view.clip run data modify storage mc_fs: ui.view.commands."$(token)31" set value {op:"paste"}
$execute if data storage mc_fs: ui.view.clip run data modify storage mc_fs: ui.view.commands."$(token)32" set value {op:"clear_clip"}
$execute if data storage mc_fs: ui.view.rows run data modify storage mc_fs: ui.view.commands."$(token)33" set value {op:"import_form"}
$execute if data storage mc_fs: ui.view.parent run data modify storage mc_fs: ui.view.commands."$(token)34" set value {op:"export",shell:"ps"}
$execute if data storage mc_fs: ui.view.parent run data modify storage mc_fs: ui.view.commands."$(token)35" set value {op:"export",shell:"bash"}

$data modify storage mc_fs: ui.view.commands."$(token)36" set value {op:"operations"}
$data modify storage mc_fs: ui.view.commands."$(token)38" set value {op:"cancel_import"}
