execute unless data storage mc_fs: w.input.content run return run data modify storage mc_fs: w.output.error set value "missing_content"
$execute if data storage mc_fs: entries[$(key)] unless data storage mc_fs: entries[$(key)].content run return run data modify storage mc_fs: w.output.error set value "is_directory"

# 同じ内容の再書き込みも成功とする
$execute if data storage mc_fs: entries[$(key)] run return run function mc_fs:write/update with storage mc_fs: w.data
data modify storage mc_fs: w.data.entry set value {kind:"file"}
data modify storage mc_fs: w.data.entry.content set from storage mc_fs: w.input.content
function mc_fs:internal/create
