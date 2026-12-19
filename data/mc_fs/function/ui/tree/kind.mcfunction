$execute if data storage mc_fs: entries[$(key)].content run return 0
data modify storage mc_fs: w.data.row.kind set value "directory"
data modify storage mc_fs: w.data.row.opened set value 0b
$execute if data storage mc_fs: ui.view.opened[$(key)] run data modify storage mc_fs: w.data.row.opened set value 1b
