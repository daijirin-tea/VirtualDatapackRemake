$execute if data storage mc_fs: ui.batch.ready[$(key)] run return 0
$execute if data storage mc_fs: entries[$(parent)] run return 1
$execute if data storage mc_fs: ui.batch.ready[$(parent)] run return 1
return 0
