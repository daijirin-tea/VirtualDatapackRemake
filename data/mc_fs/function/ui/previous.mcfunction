data modify storage mc_fs: ui.view.remaining prepend from storage mc_fs: ui.view.rows[]
data modify storage mc_fs: ui.view.rows set from storage mc_fs: ui.view.previous[-1]
data remove storage mc_fs: ui.view.previous[-1]
function mc_fs:ui/draw
