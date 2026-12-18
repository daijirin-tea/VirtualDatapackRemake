# すべてのデータを`frames[-1]`から読み込む
data modify storage mc_fs: w set from storage mc_fs: frames[-1]

execute store result score $mc_fs mc_fs.success run data get storage mc_fs: w.scores[{objective:"mc_fs.success"}].score