# 末尾の区切りと名前を取り除いて親を求める
data modify storage mc_fs: w.data.parentKey set value {path:"",kind:"directory"}
execute store result score $mc_fs mc_fs.success run data get storage mc_fs: w.data.parts[-1]
scoreboard players add $mc_fs mc_fs.success 1
execute store result storage mc_fs: w.data.length int 1 run scoreboard players get $mc_fs mc_fs.success
execute if data storage mc_fs: w.data.parts[1] run function mc_fs:internal/parent with storage mc_fs: w.data

data modify storage mc_fs: w.data.entry.path set from storage mc_fs: w.input.path
data modify storage mc_fs: w.data.entry.parent set from storage mc_fs: w.data.parentKey.path
function mc_fs:internal/append with storage mc_fs: w.data
