#> vdp_remake:mc_cmd/main
#
# 仮想関数を含むコマンドを実行します。
#
# @input macro _: {_:string}
# @output result: int

scoreboard players set $vdp_remake vdp_remake.zero 0
$data modify storage vdp_remake: out_of_frame._ set value $(_)

execute unless data storage vdp_remake: out_of_frame._._ run return fail

data modify storage vdp_remake: out_of_frame.copy set string storage vdp_remake: out_of_frame._._
execute store success score $vdp_remake vdp_remake.success run data modify storage vdp_remake: out_of_frame.copy set from storage vdp_remake: out_of_frame._._
execute if score $vdp_remake vdp_remake.success matches 1 run return fail

scoreboard players set $vdp_remake vdp_remake.continue 0
function vdp_remake:mc_cmd/syntax_check with storage vdp_remake: out_of_frame._
execute if score $vdp_remake vdp_remake.continue matches 0 run return fail

data modify storage vdp_remake: w set value {}
data modify storage vdp_remake: w.input set from storage vdp_remake: out_of_frame._._
data modify storage vdp_remake: frames append from storage vdp_remake: w
function vdp_remake:mcfunction/split_function/main
data remove storage vdp_remake: frames[-1]

data modify storage vdp_remake: out_of_frame.child_output set from storage vdp_remake: w.output

data modify storage vdp_remake: w set value {}
data modify storage vdp_remake: w.input set from storage vdp_remake: out_of_frame.child_output
data modify storage vdp_remake: frames append from storage vdp_remake: w
function vdp_remake:mcfunction/insert_function/main
data remove storage vdp_remake: frames[-1]

data modify storage vdp_remake: out_of_frame.child_output set from storage vdp_remake: w.output

scoreboard players reset $vdp_remake vdp_remake.out_of_frame_success
scoreboard players reset $vdp_remake vdp_remake.out_of_frame_result

data modify storage vdp_remake: out_of_frame.line set from storage vdp_remake: out_of_frame.child_output[0]
execute unless data storage vdp_remake: out_of_frame.child_output[2] run function vdp_remake:mc_cmd/execute_line2 with storage vdp_remake: out_of_frame.line
execute if data storage vdp_remake: out_of_frame.child_output[2] run function vdp_remake:mc_cmd/execute_line with storage vdp_remake: out_of_frame.line

data modify storage vdp_remake: out_of_frame.line set from storage vdp_remake: out_of_frame.child_output[1]
execute if data storage vdp_remake: out_of_frame.child_output[2] run function vdp_remake:mc_cmd/execute_line2 with storage vdp_remake: out_of_frame.line

data modify storage vdp_remake: out_of_frame.line set from storage vdp_remake: out_of_frame.child_output[2]
execute if data storage vdp_remake: out_of_frame.child_output[2] run function vdp_remake:mc_cmd/execute_line with storage vdp_remake: out_of_frame.line

execute if score $vdp_remake vdp_remake.out_of_frame_success matches 0 run return run function vdp_remake:mc_cmd/fail
execute if score $vdp_remake vdp_remake.out_of_frame_success matches 1 store result storage vdp_remake: out_of_frame.result int 1 run scoreboard players get $vdp_remake vdp_remake.out_of_frame_result
execute if score $vdp_remake vdp_remake.out_of_frame_success matches 1 run return run function vdp_remake:mc_cmd/result with storage vdp_remake: out_of_frame
