$execute unless data storage mc_fs: entries[$(key)] run return run data modify storage mc_fs: w.output.error set value "not_found"
$execute if data storage mc_fs: entries[$(key)].content run return run data modify storage mc_fs: w.output.error set value "not_directory"
data modify storage mc_fs: w.output set value {ok:1b,paths:[]}
$data modify storage mc_fs: w.output.paths append from storage mc_fs: entries[$(children)].path
