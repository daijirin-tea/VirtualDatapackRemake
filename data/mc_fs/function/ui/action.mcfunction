# チャットやダイアログからの要求を実行者に紐付ける
$data modify storage mc_fs: ui set value {request:$(request)}
data modify storage mc_fs: ui.owner.uuid set from entity @s UUID
execute if data storage mc_fs: ui.owner.uuid run function mc_fs:ui/restore with storage mc_fs: ui.owner
data remove storage mc_fs: ui
