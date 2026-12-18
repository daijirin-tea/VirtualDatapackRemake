data remove storage vdp_remake: queue.schedule
execute store success score $vdp_remake vdp_remake.success run data modify storage vdp_remake: queue.schedule set from storage vdp_remake: queue.schedules[0]
execute if score $vdp_remake vdp_remake.success matches 0 run return 1
data remove storage vdp_remake: queue.schedules[0]

execute store result score $vdp_remake vdp_remake.common run data get storage vdp_remake: queue.schedule.left_tick
execute store result storage vdp_remake: queue.schedule.left_tick int 1 run scoreboard players remove $vdp_remake vdp_remake.common 1

execute if score $vdp_remake vdp_remake.common matches 1.. run data modify storage vdp_remake: schedules append from storage vdp_remake: queue.schedule
execute if score $vdp_remake vdp_remake.common matches 1.. run return run function vdp_remake:process_schedules2

data modify storage vdp_remake: function_context append value [{}]
data modify storage vdp_remake: function_context[-1][0].path set from storage vdp_remake: queue.schedule.path
function vdp_remake:execute_with_context/main
data remove storage vdp_remake: function_context[-1]

function vdp_remake:process_schedules2
