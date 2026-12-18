#> vdp_remake:schedule_function/main
#
# `schedule function`に対応します
#
# @input storage vdp_remake: function_context[-1][0]: {path:string,tick:int,append:0b|1b}
# @output result: int - 予約コマンドの戻り値

data modify storage vdp_remake: w.data.this_context set from storage vdp_remake: function_context[-1][0]
data remove storage vdp_remake: function_context[-1][0]

execute if data storage vdp_remake: w.data.this_context{tick:0} run return fail
execute if data storage vdp_remake: w.data.this_context{append:0b} run function vdp_remake:schedule_function/remove with storage vdp_remake: w.data.this_context

data modify storage vdp_remake: w.data.schedule set value {}
data modify storage vdp_remake: w.data.schedule.path set from storage vdp_remake: w.data.this_context.path
data modify storage vdp_remake: w.data.schedule.left_tick set from storage vdp_remake: w.data.this_context.tick
data modify storage vdp_remake: schedules append from storage vdp_remake: w.data.schedule

return run function vdp_remake:schedule_function/return with storage vdp_remake: w.data.this_context
