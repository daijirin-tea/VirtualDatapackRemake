execute if data storage vdp_remake: schedules[] run function vdp_remake:process_schedules

execute unless data storage vdp_remake: loaded.tags_function.two[{path:"#minecraft:tick"}] run return 0
data modify storage vdp_remake: function_context append value [{path:"#minecraft:tick"}]
function vdp_remake:execute_with_context/main
data remove storage vdp_remake: function_context[-1]
