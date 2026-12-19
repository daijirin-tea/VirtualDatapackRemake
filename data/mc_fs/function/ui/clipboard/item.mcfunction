$execute unless data storage mc_fs: entries[$(key)] run return 0
$data modify storage mc_fs: ui.snapshot.items append from storage mc_fs: entries[$(key)]
$data modify storage mc_fs: ui.snapshot.items[-1].path set string storage mc_fs: ui.walk.key.path $(offset)
data remove storage mc_fs: ui.snapshot.items[-1].parent
$data modify storage mc_fs: ui.walk.pending append from storage mc_fs: entries[$(filter)].path
