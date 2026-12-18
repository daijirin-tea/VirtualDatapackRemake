#> vdp_remake:json/parse/object/main
#
# オブジェクトを解析します。
#
# @input storage vdp_remake: w.data.input_trimmed: string
# @output storage vdp_remake: w.data.output: compound

# { を削除
data modify storage vdp_remake: w.data.input_copy set from storage vdp_remake: w.data.input_trimmed
data modify storage vdp_remake: w.data.input_copy set string storage vdp_remake: w.data.input_copy 1

scoreboard players set $vdp_remake vdp_remake.ends_with_colon 0
data modify storage vdp_remake: w.data.output_list set value []
data modify storage vdp_remake: w.data.nbt set value {}

function vdp_remake:json/parse/object/loop
