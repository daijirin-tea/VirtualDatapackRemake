#> mc_fs:ui/clipboard/paste/main
#
# 全項目を検証し、重複がなければ一括で追加します。
#
# @input storage mc_fs: ui.view: Session
# @output storage mc_fs: ui.result: ChangeResult

execute unless data storage mc_fs: ui.view.rows run return 0
data modify storage mc_fs: ui.batch set value {pending:[],ready:[]}
data modify storage mc_fs: ui.batch.pending set from storage mc_fs: ui.view.clip.items
execute if data storage mc_fs: ui.request{op:"import"} run data modify storage mc_fs: ui.batch.pending set from storage mc_fs: ui.request.bundle.items
data modify storage mc_fs: ui.result set value {ok:0b,error:"invalid_path"}
execute if data storage mc_fs: ui.batch.pending[0] run function mc_fs:ui/clipboard/stage
execute if data storage mc_fs: ui.result{ok:1b} run data modify storage mc_fs: entries append from storage mc_fs: ui.batch.ready[]
function mc_fs:ui/result
