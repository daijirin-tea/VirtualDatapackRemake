data remove storage vdp_remake: w.data.value
execute store success score $vdp_remake vdp_remake.success run data modify storage vdp_remake: w.data.value set from storage vdp_remake: w.data.two_copy[0]
execute if score $vdp_remake vdp_remake.success matches 0 run return 1
data remove storage vdp_remake: w.data.two_copy[0]

data modify storage vdp_remake: w.data.context set value {}
data modify storage vdp_remake: w.data.context.path set from storage vdp_remake: w.data.value
data modify storage vdp_remake: w.data.context.arguments_compound set from storage vdp_remake: w.data.arguments_compound
data modify storage vdp_remake: function_context[-1] append from storage vdp_remake: w.data.context

function vdp_remake:execute_with_context/tag_each
