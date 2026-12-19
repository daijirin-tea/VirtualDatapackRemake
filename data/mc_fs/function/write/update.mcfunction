$data modify storage mc_fs: entries[$(key)].content set from storage mc_fs: w.input.content
data modify storage mc_fs: w.output set value {ok:1b}
