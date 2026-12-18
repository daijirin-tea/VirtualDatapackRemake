#> mc_fs:ui/create/main
#
# 現在のフォルダー内に新しい項目を作成します。
#
# @input storage mc_fs: ui.view.key: {path:string}
# @input storage mc_fs: ui.request: compound
# @output storage mc_fs: ui.result: compound

data modify storage mc_fs: ui.result set value {ok:0b,error:"invalid_path"}
data modify storage nbt_util: frames append value {input:{separator:"/"}}
data modify storage nbt_util: frames[-1].input.string set from storage mc_fs: ui.request.name
function nbt_util:string/split/main
data modify storage mc_fs: ui.parts set from storage nbt_util: frames[-1].output
data remove storage nbt_util: frames[-1]
execute if data storage mc_fs: ui.parts[1] run return 0

data modify storage nbt_util: frames append value {input:[]}
execute unless data storage mc_fs: ui.view.key{path:""} run data modify storage nbt_util: frames[-1].input append from storage mc_fs: ui.view.key.path
execute unless data storage mc_fs: ui.view.key{path:""} run data modify storage nbt_util: frames[-1].input append value "/"
data modify storage nbt_util: frames[-1].input append from storage mc_fs: ui.request.name
function nbt_util:string/join/main
data modify storage mc_fs: ui.target.path set from storage nbt_util: frames[-1].output
data remove storage nbt_util: frames[-1]

# 新規作成で既存ファイルを上書きしない
data modify storage mc_fs: frames append value {}
data modify storage mc_fs: frames[-1].input set from storage mc_fs: ui.target
function mc_fs:exists/main
execute if data storage mc_fs: frames[-1].output{exists:1b} run data modify storage mc_fs: frames[-1].output set value {ok:0b,error:"already_exists"}
execute if data storage mc_fs: frames[-1].output{ok:1b} if data storage mc_fs: ui.request{op:"mkdir"} run function mc_fs:mkdir/main
execute if data storage mc_fs: frames[-1].output{ok:1b} if data storage mc_fs: ui.request{op:"create"} run function mc_fs:ui/write
data modify storage mc_fs: ui.result set from storage mc_fs: frames[-1].output
data remove storage mc_fs: frames[-1]
