data modify storage mc_fs: w.output set value {ok:1b,exists:0b}
$execute unless data storage mc_fs: entries[$(key)] run return 0
data modify storage mc_fs: w.output.exists set value 1b
$data modify storage mc_fs: w.output.kind set from storage mc_fs: entries[$(key)].kind
