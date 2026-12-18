$execute unless data storage mc_fs: entries[$(parentKey)] run return run data modify storage mc_fs: w.output.error set value "missing_parent"
data modify storage mc_fs: entries append from storage mc_fs: w.data.entry
data modify storage mc_fs: w.output set value {ok:1b}
