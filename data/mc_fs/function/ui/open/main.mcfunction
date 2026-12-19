#> mc_fs:ui/open/main
#
# 実行者にルートディレクトリを表示します。
#
# @input entity @s: player
# @output storage mc_fs: sessions: compound

data modify storage mc_fs: ui set value {view:{opened:[],key:{path:""}}}
data modify storage mc_fs: ui.owner.uuid set from entity @s UUID
execute if data storage mc_fs: ui.owner.uuid run function mc_fs:ui/show
data remove storage mc_fs: ui
