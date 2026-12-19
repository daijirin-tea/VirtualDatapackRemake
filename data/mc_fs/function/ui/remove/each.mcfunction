execute unless data storage mc_fs: ui.walk.visited[0] run return 0
data modify storage mc_fs: ui.remove.key.path set from storage mc_fs: ui.walk.visited[0]
data remove storage mc_fs: ui.walk.visited[0]
function mc_fs:ui/remove/item with storage mc_fs: ui.remove
return run function mc_fs:ui/remove/each
