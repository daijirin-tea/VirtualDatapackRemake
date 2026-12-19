# 親のパスの長さを利用し、表示名だけを切り出す
$data modify storage mc_fs: w.data.parent set from storage mc_fs: entries[$(key)].parent
execute store result storage mc_fs: w.data.offset int 1 run data get storage mc_fs: w.data.parent
execute unless data storage mc_fs: w.data{parent:""} run data modify storage mc_fs: w.data.offset set compute default integer {type:"add",inputs:[{type:"storage",storage:"mc_fs:",path:"w.data.offset"},1]}

$execute if data storage mc_fs: entries[$(key)].content run data modify storage mc_fs: w.output prepend value {text:"",color:"white"}
$execute unless data storage mc_fs: entries[$(key)].content run function mc_fs:ui/path/directory with storage mc_fs: w.data
function mc_fs:ui/path/name with storage mc_fs: w.data

# 同じフレーム内で一段ずつ上がる
data modify storage mc_fs: w.data.key.path set from storage mc_fs: w.data.parent
execute unless data storage mc_fs: w.data.key{path:""} run return run function mc_fs:ui/path/step with storage mc_fs: w.data
