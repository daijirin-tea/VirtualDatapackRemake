#> mc_fs:ui/shell/escape/main
#
# 値をシェルの文字列リテラルに変換します。
#
# @input storage mc_fs: ui.input: string
# @output storage mc_fs: ui.escaped: string

data modify storage mc_fs: ui.chars set value []
execute if data storage mc_fs: ui.request{shell:"ps"} run data modify storage mc_fs: ui.chars append value "('"
execute if data storage mc_fs: ui.request{shell:"bash"} run data modify storage mc_fs: ui.chars append value "$'"
function mc_fs:ui/shell/escape/each
execute if data storage mc_fs: ui.request{shell:"ps"} run data modify storage mc_fs: ui.chars append value "')"
execute if data storage mc_fs: ui.request{shell:"bash"} run data modify storage mc_fs: ui.chars append value "'"

data modify storage nbt_util: frames append value {}
data modify storage nbt_util: frames[-1].input set from storage mc_fs: ui.chars
function nbt_util:string/join/main
data modify storage mc_fs: ui.escaped set from storage nbt_util: frames[-1].output
data remove storage nbt_util: frames[-1]
