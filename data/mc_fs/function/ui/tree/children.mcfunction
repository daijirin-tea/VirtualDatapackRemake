# 本文を複製せず、直下のパスだけを取得する
$data modify storage mc_fs: w.data.pending append from storage mc_fs: entries[$(filter)].path
