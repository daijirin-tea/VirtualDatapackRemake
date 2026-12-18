data modify storage vdp_remake: util set value {}
data modify storage vdp_remake: util.input set from storage vdp_remake: w.data.function_context_list
data modify storage vdp_remake: util.input prepend value "data modify storage vdp_remake: function_context append value "
data modify storage nbt_util: frames append from storage vdp_remake: util
function nbt_util:string/join/main
data modify storage vdp_remake: util set from storage nbt_util: frames[-1]
data remove storage nbt_util: frames[-1]

data modify storage vdp_remake: w.data.new_line set value {type:"normal",can_execute_after_return:0b}
data modify storage vdp_remake: w.data.new_line.value set from storage vdp_remake: util.output
data modify storage vdp_remake: w.data.output_list append from storage vdp_remake: w.data.new_line
