scoreboard players set $vdp_remake vdp_remake.common 1

# 実行時arguments_compoundはcompound型、arguments_pathはstring型になることに注意
data modify storage vdp_remake: w.data.line_list append value "function vdp_remake:execute_with_context/main"
data modify storage vdp_remake: w.data.function_context_list append value "{path:\""
data modify storage vdp_remake: w.data.function_context_list append from storage vdp_remake: w.data.line_value_item.path
data modify storage vdp_remake: w.data.function_context_list append value "\""
# return run 経由のタグは最初の戻り値で終了する
execute if data storage vdp_remake: w.data{letter:"#",line_list:["return run "]} run data modify storage vdp_remake: w.data.function_context_list append value ",first:1b"
execute if data storage vdp_remake: w.data.line_value_item.arguments_compound run data modify storage vdp_remake: w.data.function_context_list append value ",arguments_compound:"
execute if data storage vdp_remake: w.data.line_value_item.arguments_compound run data modify storage vdp_remake: w.data.function_context_list append from storage vdp_remake: w.data.line_value_item.arguments_compound
execute if data storage vdp_remake: w.data.line_value_item.arguments_path run function vdp_remake:mcfunction/insert_function/mode_1/function_arguments_path
data modify storage vdp_remake: w.data.function_context_list append value "},"
