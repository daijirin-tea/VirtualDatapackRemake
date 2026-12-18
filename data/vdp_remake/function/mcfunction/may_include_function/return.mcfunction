data modify storage vdp_remake: w.data.input_content set string storage vdp_remake: w.data.input 6

function vdp_remake:mcfunction/may_include_function/return/main

data modify storage vdp_remake: w.output set from storage vdp_remake: w.data.output
function vdp_remake:__frame__/output
function vdp_remake:reset_score
