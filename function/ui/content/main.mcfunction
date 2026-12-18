#> mc_fs:ui/content/main
#
# 本文とその型を取得します。
#
# @input storage mc_fs: ui.view.key: {path:string}
# @output storage mc_fs: ui.content: any
# @output storage mc_fs: ui.type: string

data modify storage mc_fs: frames append value {}
data modify storage mc_fs: frames[-1].input set from storage mc_fs: ui.view.key
function mc_fs:read/main
data modify storage mc_fs: ui.content set from storage mc_fs: frames[-1].output.content
data remove storage mc_fs: frames[-1]

data modify storage nbt_util: frames append value {}
data modify storage nbt_util: frames[-1].input set from storage mc_fs: ui.content
function nbt_util:type/of/main
data modify storage mc_fs: ui.type set from storage nbt_util: frames[-1].output
data remove storage nbt_util: frames[-1]
