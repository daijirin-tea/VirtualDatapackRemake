#> vdp_remake:run/main
#
# 名前空間付き関数または関数タグを実行します。
#
# @input storage vdp_remake: frames[-1].input: {path:string,arguments_compound?:compound,arguments_path?:string}
# @output storage vdp_remake: frames[-1].output: {success:1b,result:int} | {success:0b,result:0} | {}
# @output result: int | void - 成功時は値を返し、失敗時は return fail

# 入力不備は明示的な失敗として扱う
data modify storage vdp_remake: frames[-1].output set value {success:0b,result:0}
execute unless data storage vdp_remake: frames[-1].input.path run return fail

# void では execute store が書き込まないため、前回の結果を両方とも消す
data modify storage vdp_remake: frames[-1].output set value {}
data modify storage vdp_remake: function_context append value []
data modify storage vdp_remake: function_context[-1] append from storage vdp_remake: frames[-1].input
execute store success storage vdp_remake: frames[-1].output.success byte 1 store result storage vdp_remake: frames[-1].output.result int 1 run function vdp_remake:execute_with_context/main
data remove storage vdp_remake: function_context[-1]

# コンテキストを片付けてから呼び出し元にも同じ結果を返す
execute if data storage vdp_remake: frames[-1].output{success:0b} run return fail
execute if data storage vdp_remake: frames[-1].output{success:1b} run return run data get storage vdp_remake: frames[-1].output.result
