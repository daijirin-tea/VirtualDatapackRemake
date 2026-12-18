scoreboard players set $vdp_remake vdp_remake.success 1
$data modify storage vdp_remake: w.data.time_value set value $(time_string_value)f

data modify storage vdp_remake: w.data.time_value set compute default float {type:"minecraft:round",input:{type:"minecraft:mul",inputs:[{type:"minecraft:storage",storage:"vdp_remake:",path:"w.data.time_value"},24000f]}}
