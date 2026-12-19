# mc_fs.ui はプレイヤーごとの未処理入力。関数の復帰時に消費済みの入力を戻さない。
# すべてのデータを`frames[-1]`に書き込む
execute store result storage mc_fs: w.scores[{objective:"mc_fs.success"}].score int 1 run scoreboard players get $mc_fs mc_fs.success

data modify storage mc_fs: frames[-1] set from storage mc_fs: w
