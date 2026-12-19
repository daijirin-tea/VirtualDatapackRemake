#> mc_fs:write/main
#
# ファイルを作成または上書きします
#
# @input storage mc_fs: frames[-1].input: {path:string,content:any}
# @output storage mc_fs: frames[-1].output: {ok:1b} | {ok:0b,error:string}

function mc_fs:__frame__/input
data modify storage mc_fs: w.output set value {ok:0b,error:"invalid_path"}

# 失敗時も必ずフレームに結果を返す
execute if function mc_fs:internal/prepare run function mc_fs:write/apply with storage mc_fs: w.data
function mc_fs:__frame__/output
