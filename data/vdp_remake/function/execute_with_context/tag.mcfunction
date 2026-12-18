scoreboard players set $vdp_remake vdp_remake.continue 0
function vdp_remake:execute_with_context/set_two_copy with storage vdp_remake: function_context[-1][0]
data modify storage vdp_remake: w.data.first set from storage vdp_remake: function_context[-1][0].first
data remove storage vdp_remake: function_context[-1][0]
execute unless data storage vdp_remake: w.data.two_copy run scoreboard players set $vdp_remake vdp_remake.continue 0
execute if score $vdp_remake vdp_remake.continue matches 0 run scoreboard players set $vdp_remake vdp_remake.success 0
execute if score $vdp_remake vdp_remake.continue matches 0 run scoreboard players set $vdp_remake vdp_remake.result 0
execute if score $vdp_remake vdp_remake.continue matches 0 run return run data remove storage vdp_remake: frames[-1]

# 0 は戻り値なし、1 は成功あり、2 は失敗のみ
scoreboard players set $vdp_remake vdp_remake.mode 0
scoreboard players set $vdp_remake vdp_remake.result 0
data modify storage vdp_remake: function_context append value []
function vdp_remake:execute_with_context/tag_each
execute if data storage vdp_remake: function_context[-1][0] run function vdp_remake:execute_with_context/tag_execute
data remove storage vdp_remake: function_context[-1]

data remove storage vdp_remake: frames[-1]

execute if score $vdp_remake vdp_remake.mode matches 0 run scoreboard players reset $vdp_remake vdp_remake.success
execute if score $vdp_remake vdp_remake.mode matches 0 run scoreboard players reset $vdp_remake vdp_remake.result
execute if score $vdp_remake vdp_remake.mode matches 1 run scoreboard players set $vdp_remake vdp_remake.success 1
execute if score $vdp_remake vdp_remake.mode matches 2 run scoreboard players set $vdp_remake vdp_remake.success 0
