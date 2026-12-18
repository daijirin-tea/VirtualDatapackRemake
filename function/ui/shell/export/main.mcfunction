#> mc_fs:ui/shell/export/main
#
# 既存ファイルを置換しない一行のシェルコマンドを作ります。
#
# @input storage mc_fs: ui.snapshot: Clipboard
# @output storage mc_fs: ui.command: string

data modify storage mc_fs: ui.parts set value []
execute if data storage mc_fs: ui.request{shell:"ps"} run data modify storage mc_fs: ui.parts append value "& { $ErrorActionPreference='Stop'; $u=[Text.UTF8Encoding]::new($false); $base=(Get-Location).ProviderPath; "
execute if data storage mc_fs: ui.request{shell:"bash"} run data modify storage mc_fs: ui.parts append value "( set -eC; "
function mc_fs:ui/shell/export/each
execute if data storage mc_fs: ui.invalid run return run title @s actionbar {text:"UTF-8 文字列と通常のファイル名だけを書き出せます",color:"red"}
execute if data storage mc_fs: ui.request{shell:"ps"} run data modify storage mc_fs: ui.parts append value "}"
execute if data storage mc_fs: ui.request{shell:"bash"} run data modify storage mc_fs: ui.parts append value ")"

data modify storage nbt_util: frames append value {}
data modify storage nbt_util: frames[-1].input set from storage mc_fs: ui.parts
function nbt_util:string/join/main
data modify storage mc_fs: ui.command set from storage nbt_util: frames[-1].output
data modify storage nbt_util: frames[-1].input set from storage mc_fs: ui.command
function nbt_util:string/quote/main
data modify storage mc_fs: ui.quoted set from storage nbt_util: frames[-1].output
data remove storage nbt_util: frames[-1]
function mc_fs:ui/shell/export/show with storage mc_fs: ui
