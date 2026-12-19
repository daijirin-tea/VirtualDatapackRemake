data modify storage mc_fs: ui.view.rows set value []
function mc_fs:ui/take
execute if data storage mc_fs: ui.skip[0] if data storage mc_fs: ui.view.remaining[0] run return run function mc_fs:ui/skip
function mc_fs:ui/draw
