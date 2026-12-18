# 子のフレームが取り除かれた時点で、親に結果を書き込む。void なら空のまま。
data modify storage vdp_remake: w.data.child set value {}
function vdp_remake:__frame__/store
execute store success storage vdp_remake: frames[-1].data.child.success byte 1 store result storage vdp_remake: frames[-1].data.child.result int 1 run function vdp_remake:execute_with_context/main
function vdp_remake:__frame__/load

# 失敗で先行する成功を取り消さず、成功した値だけを合計する
execute if data storage vdp_remake: w.data.child{success:0b} if score $vdp_remake vdp_remake.mode matches 0 run scoreboard players set $vdp_remake vdp_remake.mode 2
execute if data storage vdp_remake: w.data.child{success:1b} run scoreboard players set $vdp_remake vdp_remake.mode 1
execute if data storage vdp_remake: w.data.child{success:1b} store result score $vdp_remake vdp_remake.common run data get storage vdp_remake: w.data.child.result
execute if data storage vdp_remake: w.data.child{success:1b} run scoreboard players operation $vdp_remake vdp_remake.result += $vdp_remake vdp_remake.common

execute if data storage vdp_remake: w.data{first:1b} if data storage vdp_remake: w.data.child.success run return 1
execute if data storage vdp_remake: function_context[-1][0] run function vdp_remake:execute_with_context/tag_execute
