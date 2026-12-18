data modify storage nbt_util: frames append value {}
data modify storage nbt_util: frames[-1].input set from storage mc_fs: ui.item.content
function nbt_util:type/of/main
data modify storage mc_fs: ui.type set from storage nbt_util: frames[-1].output
execute unless data storage mc_fs: ui{type:"string"} run data modify storage mc_fs: ui.invalid set value 1b
data remove storage nbt_util: frames[-1]
execute if data storage mc_fs: ui.invalid run return 0
data modify storage mc_fs: ui.input set from storage mc_fs: ui.item.content
function mc_fs:ui/shell/escape/main
