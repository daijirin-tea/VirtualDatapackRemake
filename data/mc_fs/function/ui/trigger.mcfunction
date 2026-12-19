# プレイヤーが入力できるのは整数だけ。処理内容は保存済みの表から引く。
data modify storage mc_fs: ui set value {}
data modify storage mc_fs: ui.owner.uuid set from entity @s UUID
execute store result storage mc_fs: ui.owner.code int 1 run scoreboard players get @s mc_fs.ui
scoreboard players set @s mc_fs.ui 0
function mc_fs:ui/dispatch with storage mc_fs: ui.owner
data remove storage mc_fs: ui
