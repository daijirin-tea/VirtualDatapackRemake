data modify storage vdp_remake: w.data.pack_mcmeta_content set from storage vdp_remake: w.data.datapack.items[{type:"file",name:"pack",extension:".mcmeta"}].value
data modify storage vdp_remake: w.data.pack_mcmeta_initial set string storage vdp_remake: w.data.pack_mcmeta_content 0 1
execute if data storage vdp_remake: w.data{pack_mcmeta_initial:"\uFEFF"} run data modify storage vdp_remake: w.data.pack_mcmeta_content set string storage vdp_remake: w.data.pack_mcmeta_content 1

function vdp_remake:__frame__/store
data modify storage vdp_remake: temporary set from storage vdp_remake: w
data modify storage vdp_remake: w set value {}
data modify storage vdp_remake: w.input set from storage vdp_remake: temporary.data.pack_mcmeta_content
data modify storage vdp_remake: frames append from storage vdp_remake: w
function vdp_remake:json/parse/main
data modify storage vdp_remake: temporary set from storage vdp_remake: w
data remove storage vdp_remake: frames[-1]
function vdp_remake:__frame__/load

execute if data storage vdp_remake: temporary.output{error:1b} run function vdp_remake:v_reload/logs/failed_to_read_metadata
execute if data storage vdp_remake: temporary.output{error:1b} run return run scoreboard players set $vdp_remake vdp_remake.continue 0

data modify storage vdp_remake: w.data.json set from storage vdp_remake: temporary.output.value
data modify storage vdp_remake: w.data.nbt set from storage vdp_remake: temporary.output.nbt
execute unless data storage vdp_remake: w.data.json{type:"object"} run function vdp_remake:v_reload/logs/failed_to_read_metadata
execute unless data storage vdp_remake: w.data.json{type:"object"} run return run scoreboard players set $vdp_remake vdp_remake.continue 0

execute unless data storage vdp_remake: w.data.json.value[{key:"pack"}].value{type:"object"}.value[{key:"description"}].value run function vdp_remake:v_reload/logs/failed_to_read_metadata
execute unless data storage vdp_remake: w.data.json.value[{key:"pack"}].value{type:"object"}.value[{key:"description"}].value run return run scoreboard players set $vdp_remake vdp_remake.continue 0

scoreboard players set $vdp_remake vdp_remake.success 0
function vdp_remake:v_reload/is_description_text with storage vdp_remake: w.data.nbt.pack
execute if data storage vdp_remake: w.data.json.value[{key:"pack"}].value.value[{key:"description"}].value{type:"string"} run scoreboard players set $vdp_remake vdp_remake.success 1
execute if score $vdp_remake vdp_remake.success matches 0 run function vdp_remake:v_reload/logs/failed_to_read_metadata
execute if score $vdp_remake vdp_remake.success matches 0 run return run scoreboard players set $vdp_remake vdp_remake.continue 0

execute if data storage vdp_remake: w.data.json.value[{key:"filter"}] run function vdp_remake:v_reload/logs/filter_unsupported
execute if data storage vdp_remake: w.data.json.value[{key:"features"}] run function vdp_remake:v_reload/logs/features_unsupported
execute if data storage vdp_remake: w.data.json.value[{key:"overlays"}] run function vdp_remake:v_reload/logs/overlays_unsupported
