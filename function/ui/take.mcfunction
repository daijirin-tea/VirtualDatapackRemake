execute unless data storage mc_fs: ui.view.remaining[0] run return 0
data modify storage mc_fs: ui.view.rows append from storage mc_fs: ui.view.remaining[0]
data remove storage mc_fs: ui.view.remaining[0]
execute unless data storage mc_fs: ui.view.rows[7] run function mc_fs:ui/take
