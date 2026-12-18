execute if data storage vdp_remake: w.data.line_value_item{type:"function"} run data modify storage vdp_remake: w.data.line_list append value "function "
execute if data storage vdp_remake: w.data.line_value_item{type:"function"} run data modify storage vdp_remake: w.data.line_list append from storage vdp_remake: w.data.line_value_item.path
execute if data storage vdp_remake: w.data.line_value_item{type:"function"}.arguments_compound run data modify storage vdp_remake: w.data.line_list append value " "
execute if data storage vdp_remake: w.data.line_value_item{type:"function"}.arguments_compound run data modify storage vdp_remake: w.data.line_list append from storage vdp_remake: w.data.line_value_item.arguments_compound
execute if data storage vdp_remake: w.data.line_value_item{type:"function"}.arguments_path run data modify storage vdp_remake: w.data.line_list append value " with "
execute if data storage vdp_remake: w.data.line_value_item{type:"function"}.arguments_path run data modify storage vdp_remake: w.data.line_list append from storage vdp_remake: w.data.line_value_item.arguments_path
execute if data storage vdp_remake: w.data.line_value_item{type:"function"} run return 1

execute if data storage vdp_remake: w.data.line_value_item{type:"schedule_function"} run data modify storage vdp_remake: w.data.line_list append value "schedule function "
execute if data storage vdp_remake: w.data.line_value_item{type:"schedule_function"} run data modify storage vdp_remake: w.data.line_list append from storage vdp_remake: w.data.line_value_item.path
execute if data storage vdp_remake: w.data.line_value_item{type:"schedule_function"} run data modify storage vdp_remake: w.data.line_list append value " "
execute if data storage vdp_remake: w.data.line_value_item{type:"schedule_function"} run data modify storage vdp_remake: w.data.line_list append string storage vdp_remake: w.data.line_value_item.tick
execute if data storage vdp_remake: w.data.line_value_item{type:"schedule_function"} run data modify storage vdp_remake: w.data.line_list append value " "
execute if data storage vdp_remake: w.data.line_value_item{type:"schedule_function",append:1b} run data modify storage vdp_remake: w.data.line_list append value "append"
execute if data storage vdp_remake: w.data.line_value_item{type:"schedule_function",append:0b} run data modify storage vdp_remake: w.data.line_list append value "replace"
execute if data storage vdp_remake: w.data.line_value_item{type:"schedule_function"} run return 1

execute if data storage vdp_remake: w.data.line_value_item{type:"schedule_clear"} run data modify storage vdp_remake: w.data.line_list append value "schedule clear "
execute if data storage vdp_remake: w.data.line_value_item{type:"schedule_clear"} run data modify storage vdp_remake: w.data.line_list append from storage vdp_remake: w.data.line_value_item.path
execute if data storage vdp_remake: w.data.line_value_item{type:"schedule_clear"} run return 1

execute if data storage vdp_remake: w.data.line_value_item{type:"debug_function"} run data modify storage vdp_remake: w.data.line_list append value "debug function "
execute if data storage vdp_remake: w.data.line_value_item{type:"debug_function"} run data modify storage vdp_remake: w.data.line_list append from storage vdp_remake: w.data.line_value_item.path
execute if data storage vdp_remake: w.data.line_value_item{type:"debug_function"} run return 1

execute if data storage vdp_remake: w.data.line_value_item{type:"execute_if_unless_function"} run data modify storage vdp_remake: w.data.line_list append value "function "
execute if data storage vdp_remake: w.data.line_value_item{type:"execute_if_unless_function"} run data modify storage vdp_remake: w.data.line_list append from storage vdp_remake: w.data.line_value_item.path
execute if data storage vdp_remake: w.data.line_value_item{type:"execute_if_unless_function"} run return 1
