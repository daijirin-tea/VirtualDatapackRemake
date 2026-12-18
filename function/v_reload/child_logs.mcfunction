data remove storage vdp_remake: w.data.child_log
execute store success score $vdp_remake vdp_remake.success run data modify storage vdp_remake: w.data.child_log set from storage vdp_remake: w.data.child_logs[0]
execute if score $vdp_remake vdp_remake.success matches 0 run return 1
data remove storage vdp_remake: w.data.child_logs[0]

data modify storage vdp_remake: w.data.output.logs append from storage vdp_remake: w.data.child_log

function vdp_remake:v_reload/child_logs
