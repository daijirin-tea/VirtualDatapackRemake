data modify storage vdp_remake: w.data.output.success set value 0b
data modify storage vdp_remake: w.data.output.value set value []

data modify storage vdp_remake: w.output set from storage vdp_remake: w.data.output
function vdp_remake:__frame__/output
function vdp_remake:reset_score
