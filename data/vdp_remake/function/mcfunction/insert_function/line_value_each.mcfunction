data remove storage vdp_remake: w.data.line_value_item
execute store success score $vdp_remake vdp_remake.success run data modify storage vdp_remake: w.data.line_value_item set from storage vdp_remake: w.data.line_value_copy[0]
execute if score $vdp_remake vdp_remake.success matches 0 run return 1
data remove storage vdp_remake: w.data.line_value_copy[0]

execute unless data storage vdp_remake: w.data.line_value_item{} run data modify storage vdp_remake: w.data.line_list append from storage vdp_remake: w.data.line_value_item
execute unless data storage vdp_remake: w.data.line_value_item{} run return run function vdp_remake:mcfunction/insert_function/line_value_each

# mode=0 -> VDPに存在しない, common=0 -> function_contextを使用しない
scoreboard players set $vdp_remake vdp_remake.mode 0
scoreboard players set $vdp_remake vdp_remake.common 0
function vdp_remake:mcfunction/insert_function/path_check with storage vdp_remake: w.data.line_value_item

execute if score $vdp_remake vdp_remake.mode matches 0 run function vdp_remake:mcfunction/insert_function/mode_0
execute if score $vdp_remake vdp_remake.mode matches 1 run function vdp_remake:mcfunction/insert_function/mode_1

function vdp_remake:mcfunction/insert_function/line_value_each
