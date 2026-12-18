# 文字列以外の NBT はコマンドとして解釈しない
data modify storage nbt_util: frames append value {}
data modify storage nbt_util: frames[-1].input set from storage vdp_remake: w.data.read.content
function nbt_util:type/of/main
data modify storage vdp_remake: w.data.type set from storage nbt_util: frames[-1].output
data remove storage nbt_util: frames[-1]
execute unless data storage vdp_remake: w.data{type:"string"} run return 0

data modify storage vdp_remake: w.data.item.type set value "file"
data modify storage vdp_remake: w.data.item.value set from storage vdp_remake: w.data.read.content
data modify storage vdp_remake: w.data.item.extension set value ""
execute if data storage vdp_remake: w.data.item{name:"pack.mcmeta"} run data modify storage vdp_remake: w.data.item.extension set value ".mcmeta"
data modify storage vdp_remake: w.data.suffix set value ""
data modify storage vdp_remake: w.data.suffix set string storage vdp_remake: w.data.item.name -11
execute if data storage vdp_remake: w.data{suffix:".mcfunction"} run data modify storage vdp_remake: w.data.item.extension set value ".mcfunction"
data modify storage vdp_remake: w.data.suffix set value ""
data modify storage vdp_remake: w.data.suffix set string storage vdp_remake: w.data.item.name -5
execute if data storage vdp_remake: w.data{suffix:".json"} run data modify storage vdp_remake: w.data.item.extension set value ".json"
execute if data storage vdp_remake: w.data.item{extension:".mcmeta"} run data modify storage vdp_remake: w.data.item.name set string storage vdp_remake: w.data.item.name 0 -7
execute if data storage vdp_remake: w.data.item{extension:".mcfunction"} run data modify storage vdp_remake: w.data.item.name set string storage vdp_remake: w.data.item.name 0 -11
execute if data storage vdp_remake: w.data.item{extension:".json"} run data modify storage vdp_remake: w.data.item.name set string storage vdp_remake: w.data.item.name 0 -5
data modify storage vdp_remake: w.output append from storage vdp_remake: w.data.item
