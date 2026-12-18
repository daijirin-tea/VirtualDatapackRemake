data remove storage vdp_remake: w.data.child_log
data remove storage vdp_remake: w.data.child_value
data modify storage vdp_remake: w.data.child_log set from storage vdp_remake: w.data.child_logs[0]
data modify storage vdp_remake: w.data.child_value set from storage vdp_remake: w.data.child_values[0]
execute unless data storage vdp_remake: w.data.child_log unless data storage vdp_remake: w.data.child_value run return 1
data remove storage vdp_remake: w.data.child_logs[0]
data remove storage vdp_remake: w.data.child_values[0]

execute if data storage vdp_remake: w.data.child_log run data modify storage vdp_remake: w.data.output.logs append from storage vdp_remake: w.data.child_log
function vdp_remake:v_reload/confirm_tags_function/tag_each_value with storage vdp_remake: w.data

function vdp_remake:v_reload/confirm_tags_function/tag_each
