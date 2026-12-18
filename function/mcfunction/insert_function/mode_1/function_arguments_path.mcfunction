data modify storage vdp_remake: w.data.function_context_list append value ",arguments_path:"

data modify storage vdp_remake: util set value {}
data modify storage vdp_remake: util.input set from storage vdp_remake: w.data.line_value_item.arguments_path
data modify storage nbt_util: frames append from storage vdp_remake: util
function nbt_util:string/quote/main
data modify storage vdp_remake: util set from storage nbt_util: frames[-1]
data remove storage nbt_util: frames[-1]

data modify storage vdp_remake: w.data.function_context_list append from storage vdp_remake: util.output
