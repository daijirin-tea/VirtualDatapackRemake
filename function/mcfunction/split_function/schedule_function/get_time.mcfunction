data modify storage vdp_remake: w.data.time_string set from storage vdp_remake: w.data.arguments_list[1]
data modify storage vdp_remake: w.data.time_string_final set string storage vdp_remake: w.data.time_string -1
data modify storage vdp_remake: w.data.time_string_value set from storage vdp_remake: w.data.time_string
execute if data storage vdp_remake: w.data{time_string_final:"t"} run data modify storage vdp_remake: w.data.time_string_value set string storage vdp_remake: w.data.time_string 0 -1
execute if data storage vdp_remake: w.data{time_string_final:"s"} run data modify storage vdp_remake: w.data.time_string_value set string storage vdp_remake: w.data.time_string 0 -1
execute if data storage vdp_remake: w.data{time_string_final:"d"} run data modify storage vdp_remake: w.data.time_string_value set string storage vdp_remake: w.data.time_string 0 -1

scoreboard players set $vdp_remake vdp_remake.success 0
execute if data storage vdp_remake: w.data{time_string_final:"s"} run function vdp_remake:mcfunction/split_function/schedule_function/second with storage vdp_remake: w.data
execute if data storage vdp_remake: w.data{time_string_final:"d"} run function vdp_remake:mcfunction/split_function/schedule_function/day with storage vdp_remake: w.data
execute unless data storage vdp_remake: w.data{time_string_final:"s"} unless data storage vdp_remake: w.data{time_string_final:"d"} run function vdp_remake:mcfunction/split_function/schedule_function/tick with storage vdp_remake: w.data
execute if score $vdp_remake vdp_remake.success matches 0 run scoreboard players set $vdp_remake vdp_remake.tick 2147483647
execute if score $vdp_remake vdp_remake.success matches 0 run return 1

execute store result score $vdp_remake vdp_remake.tick run data get storage vdp_remake: w.data.time_value
