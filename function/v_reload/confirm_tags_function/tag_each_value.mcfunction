$execute if data storage vdp_remake: w.data.duplication_checker."$(child_value)" run return 1

$data modify storage vdp_remake: w.data.duplication_checker."$(child_value)" set value 1b
execute if data storage vdp_remake: w.data.child_value run data modify storage vdp_remake: w.data.output.value append from storage vdp_remake: w.data.child_value
