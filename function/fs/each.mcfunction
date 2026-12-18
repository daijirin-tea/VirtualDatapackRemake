data modify storage vdp_remake: w.data.key.path set from storage vdp_remake: w.data.paths[0]
data remove storage vdp_remake: w.data.paths[0]
data modify storage vdp_remake: w.data.item set value {}
function vdp_remake:fs/name with storage vdp_remake: w.data

# 読み取り結果からファイルとディレクトリを判別する
data modify storage mc_fs: frames append value {}
data modify storage mc_fs: frames[-1].input set from storage vdp_remake: w.data.key
function mc_fs:read/main
data modify storage vdp_remake: w.data.read set from storage mc_fs: frames[-1].output
data remove storage mc_fs: frames[-1]

execute if data storage vdp_remake: w.data.read{ok:1b} run function vdp_remake:fs/file
execute if data storage vdp_remake: w.data.read{error:"is_directory"} run function vdp_remake:fs/directory
execute if data storage vdp_remake: w.data.paths[0] run return run function vdp_remake:fs/each
