#> vdp_remake:execute_with_context/main
#
# ロードされたVDP上の関数を実行します
#
# @input storage vdp_remake: function_context[-1][0]: {path:string,arguments_compound?:compound,arguments_path?:string} - 名前空間は省略不可
# @output result: int | void - 失敗時は return fail、明示的な戻り値がなければ void

data modify storage vdp_remake: frames append value {}
function vdp_remake:__frame__/input

scoreboard players set $vdp_remake vdp_remake.zero 0
data modify storage vdp_remake: w set value {}
data modify storage vdp_remake: w.data.arguments_compound set from storage vdp_remake: function_context[-1][0].arguments_compound
execute if data storage vdp_remake: function_context[-1][0].arguments_path run function vdp_remake:execute_with_context/set_arguments with storage vdp_remake: function_context[-1][0]

data remove storage vdp_remake: w.data.letter
data modify storage vdp_remake: w.data.letter set string storage vdp_remake: function_context[-1][0].path 0 1

execute if data storage vdp_remake: w.data{letter:"#"} run function vdp_remake:execute_with_context/tag
execute unless data storage vdp_remake: w.data{letter:"#"} run function vdp_remake:execute_with_context/function

execute if score $vdp_remake vdp_remake.success matches 0 run return fail
execute if score $vdp_remake vdp_remake.success matches 1 run return run scoreboard players get $vdp_remake vdp_remake.result
