$execute unless data storage mc_fs: entries[$(key)] run return run data modify storage mc_fs: w.output.error set value "not_found"
$execute unless data storage mc_fs: entries[$(key)].content run return run data modify storage mc_fs: w.output.error set value "is_directory"
data modify storage mc_fs: w.output set value {ok:1b}
$data modify storage mc_fs: w.output.content set from storage mc_fs: entries[$(key)].content
