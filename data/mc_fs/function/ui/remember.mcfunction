# 下2桁を操作番号に使う。結合後も符号付き整数の範囲に収める。
execute store result storage mc_fs: ui.view.token int 1 run random value 1000000..20000000
data modify storage mc_fs: ui.view.field set value "$(name)"
data modify storage mc_fs: ui.view.text set value "$(content)"
data modify storage mc_fs: ui.view.commands set value {}
function mc_fs:ui/register with storage mc_fs: ui.view
function mc_fs:ui/heading/main
function mc_fs:ui/persist with storage mc_fs: ui.owner
scoreboard players set @s mc_fs.ui 0
scoreboard players enable @s mc_fs.ui
