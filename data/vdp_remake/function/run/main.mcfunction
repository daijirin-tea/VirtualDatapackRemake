#> vdp_remake:run/main
#
# 名前空間付き関数または関数タグを実行します。
#
# @input storage vdp_remake: frames[-1].input: {path:string,arguments_compound?:compound,arguments_path?:string}
# @output storage vdp_remake: frames[-1].output: {success:byte,result:int}

data modify storage vdp_remake: frames[-1].output set value {success:0b,result:0}
execute unless data storage vdp_remake: frames[-1].input.path run return fail
data modify storage vdp_remake: function_context append value []
data modify storage vdp_remake: function_context[-1] append from storage vdp_remake: frames[-1].input
execute store success storage vdp_remake: frames[-1].output.success byte 1 store result storage vdp_remake: frames[-1].output.result int 1 run function vdp_remake:execute_with_context/main
data remove storage vdp_remake: function_context[-1]
