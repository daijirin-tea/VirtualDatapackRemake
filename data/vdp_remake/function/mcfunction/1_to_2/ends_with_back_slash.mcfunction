data remove storage vdp_remake: w.data.next_line
execute store success score $vdp_remake vdp_remake.success run data modify storage vdp_remake: w.data.next_line set from storage vdp_remake: w.data.input_copy[0]
execute if score $vdp_remake vdp_remake.success matches 0 run return run scoreboard players set $vdp_remake vdp_remake.error 1
data remove storage vdp_remake: w.data.input_copy[0]

data modify storage vdp_remake: w.data.line set string storage vdp_remake: w.data.line 0 -1
data modify storage vdp_remake: util set value {input:[]}

data modify storage vdp_remake: util.input append from storage vdp_remake: w.data.line
data modify storage vdp_remake: util.input append from storage vdp_remake: w.data.next_line
data modify storage nbt_util: frames append from storage vdp_remake: util
function nbt_util:string/join/main
data modify storage vdp_remake: util set from storage nbt_util: frames[-1]
data remove storage nbt_util: frames[-1]
data modify storage vdp_remake: w.data.line set from storage vdp_remake: util.output

data modify storage vdp_remake: w.data.line_end set string storage vdp_remake: w.data.line -1

execute if score $vdp_remake vdp_remake.error matches 0 if data storage vdp_remake: w.data{line_end:"\\"} run function vdp_remake:mcfunction/1_to_2/ends_with_back_slash
