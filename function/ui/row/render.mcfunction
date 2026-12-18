execute if data storage mc_fs: ui.line{kind:"file"} run return run function mc_fs:ui/row/text with storage mc_fs: ui.line
data modify storage mc_fs: ui.line.mark set value "[+]"
execute if data storage mc_fs: ui.line{opened:1b} run data modify storage mc_fs: ui.line.mark set value "[-]"
function mc_fs:ui/row/directory with storage mc_fs: ui.line
