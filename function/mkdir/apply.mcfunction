$execute if data storage mc_fs: entries[$(key)] run return run data modify storage mc_fs: w.output.error set value "already_exists"
data modify storage mc_fs: w.data.entry set value {kind:"directory"}
function mc_fs:internal/create
