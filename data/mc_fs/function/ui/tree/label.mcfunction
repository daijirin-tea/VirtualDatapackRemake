$data modify storage mc_fs: w.data.row.name set string storage mc_fs: w.data.row.key.path $(offset)
$execute if data storage mc_fs: w.data.pending[0] run data modify storage mc_fs: w.data.row.branch set value "$(prefix) ├ "
$execute unless data storage mc_fs: w.data.pending[0] run data modify storage mc_fs: w.data.row.branch set value "$(prefix) └ "
$execute if data storage mc_fs: w.data.pending[0] run data modify storage mc_fs: w.data.child.prefix set value "$(prefix) │ "
$execute unless data storage mc_fs: w.data.pending[0] run data modify storage mc_fs: w.data.child.prefix set value "$(prefix)   "
