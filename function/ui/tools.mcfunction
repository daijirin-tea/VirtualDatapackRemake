$execute if data storage mc_fs: ui{type:"string"} run tellraw @s {text:"[本文を編集] ",color:"green",click_event:{action:"run_command",command:'function mc_fs:ui/action {request:{token:$(token),op:"edit"}}'}}
execute unless data storage mc_fs: ui{type:"string"} run tellraw @s {text:"文字列以外の本文は閲覧専用です",color:"gray"}
$tellraw @s {text:"[削除] ",color:"red",click_event:{action:"run_command",command:'function mc_fs:ui/action {request:{token:$(token),op:"confirm"}}'}}
