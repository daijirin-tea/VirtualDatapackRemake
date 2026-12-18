# 空の関数は空リストを持つ。未登録の関数だけを失敗とする。
$execute unless data storage vdp_remake: loaded.function.five[{path:"$(path)"}].value run return 0
scoreboard players set $vdp_remake vdp_remake.continue 1
$data modify storage vdp_remake: w.data.five_copy set from storage vdp_remake: loaded.function.five[{path:"$(path)"}].value
