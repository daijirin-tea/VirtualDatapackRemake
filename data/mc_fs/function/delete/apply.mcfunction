$execute unless data storage mc_fs: entries[$(key)] run return run data modify storage mc_fs: w.output.error set value "not_found"
execute if data storage mc_fs: w.input{path:""} run return run data modify storage mc_fs: w.output.error set value "root"
$execute if data storage mc_fs: entries[$(children)] run return run data modify storage mc_fs: w.output.error set value "not_empty"
$data remove storage mc_fs: entries[$(key)]
data modify storage mc_fs: w.output set value {ok:1b}
