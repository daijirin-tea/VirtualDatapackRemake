data remove storage vdp_remake: w.data.datapack
execute store success score $vdp_remake vdp_remake.success run data modify storage vdp_remake: w.data.datapack set from storage vdp_remake: w.data.datapacks_copy[0]
execute if score $vdp_remake vdp_remake.success matches 0 run return 1
data remove storage vdp_remake: w.data.datapacks_copy[0]

execute unless data storage vdp_remake: w.data.datapack{type:"directory"} run function vdp_remake:v_reload/logs/ignoring_file
execute unless data storage vdp_remake: w.data.datapack{type:"directory"} run return run function vdp_remake:v_reload/datapack

execute unless data storage vdp_remake: w.data.datapack.items[{type:"file",name:"pack",extension:".mcmeta"}] run function vdp_remake:v_reload/logs/ignoring_dir
execute unless data storage vdp_remake: w.data.datapack.items[{type:"file",name:"pack",extension:".mcmeta"}] run return run function vdp_remake:v_reload/datapack

scoreboard players set $vdp_remake vdp_remake.continue 1
function vdp_remake:v_reload/pack_mcmeta
execute if score $vdp_remake vdp_remake.continue matches 0 run return run function vdp_remake:v_reload/datapack

execute unless data storage vdp_remake: w.data.datapack.items[{type:"directory",name:"data"}] run return run function vdp_remake:v_reload/datapack

data modify storage vdp_remake: w.data.namespaces set from storage vdp_remake: w.data.datapack.items[{type:"directory",name:"data"}].items
function vdp_remake:v_reload/namespace

function vdp_remake:v_reload/datapack
