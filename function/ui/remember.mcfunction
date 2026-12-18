# プレイヤーごとに最新の画面だけを保存する
$data remove storage mc_fs: sessions[$(owner)]
data modify storage mc_fs: ui.view.uuid set from storage mc_fs: ui.owner.uuid
data modify storage mc_fs: ui.view.field set value "$(name)"
data modify storage mc_fs: ui.view.text set value "$(content)"
execute store result storage mc_fs: ui.view.token int 1 run random value 1..2000000000
data modify storage mc_fs: sessions append from storage mc_fs: ui.view
