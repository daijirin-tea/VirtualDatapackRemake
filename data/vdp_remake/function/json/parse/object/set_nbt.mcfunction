$data modify storage vdp_remake: w.data.nbt.$(quoted_key) set from storage vdp_remake: w.data.nbt_value
$data modify storage vdp_remake: w.data.output_list[{key:$(quoted_key)}].value set from storage vdp_remake: w.data.property.value
