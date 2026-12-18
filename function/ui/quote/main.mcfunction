#> mc_fs:ui/quote/main
#
# 編集欄の初期値を SNBT 文字列に変換します。
#
# @input storage mc_fs: ui.content: string
# @output storage mc_fs: ui.view.initial: string

data modify storage nbt_util: frames append value {}
data modify storage nbt_util: frames[-1].input set from storage mc_fs: ui.content
function nbt_util:string/quote/main
data modify storage mc_fs: ui.view.initial set from storage nbt_util: frames[-1].output
data remove storage nbt_util: frames[-1]
