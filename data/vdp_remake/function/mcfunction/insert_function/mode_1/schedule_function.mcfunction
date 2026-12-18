scoreboard players set $vdp_remake vdp_remake.common 1

data modify storage vdp_remake: w.data.line_list append value "function vdp_remake:schedule_function/main"
data modify storage vdp_remake: w.data.function_context_list append value "{path:\""
data modify storage vdp_remake: w.data.function_context_list append from storage vdp_remake: w.data.line_value_item.path
data modify storage vdp_remake: w.data.function_context_list append value "\",tick:"
data modify storage vdp_remake: w.data.function_context_list append string storage vdp_remake: w.data.line_value_item.tick
data modify storage vdp_remake: w.data.function_context_list append value ",append:"
data modify storage vdp_remake: w.data.function_context_list append string storage vdp_remake: w.data.line_value_item.append
data modify storage vdp_remake: w.data.function_context_list append value "},"
