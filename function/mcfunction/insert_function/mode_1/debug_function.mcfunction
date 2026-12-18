scoreboard players set $vdp_remake vdp_remake.common 1

data modify storage vdp_remake: w.data.line_list append value "debug function vdp_remake:execute_with_context/main"
data modify storage vdp_remake: w.data.function_context_list append value "{path:\""
data modify storage vdp_remake: w.data.function_context_list append from storage vdp_remake: w.data.line_value_item.path
data modify storage vdp_remake: w.data.function_context_list append value "\"},"
