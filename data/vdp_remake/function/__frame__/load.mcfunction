# out_of_frame 系のスコアは呼び出し元に結果を渡すため復元対象から外す。
# 親フレームの作業領域とスコアを復元する
data modify storage vdp_remake: w set from storage vdp_remake: frames[-1]

execute store result score $vdp_remake vdp_remake.index run data get storage vdp_remake: w.scores[{objective:"vdp_remake.index"}].score
execute store result score $vdp_remake vdp_remake.start_index run data get storage vdp_remake: w.scores[{objective:"vdp_remake.start_index"}].score
execute store result score $vdp_remake vdp_remake.end_index run data get storage vdp_remake: w.scores[{objective:"vdp_remake.end_index"}].score
execute store result score $vdp_remake vdp_remake.escaped run data get storage vdp_remake: w.scores[{objective:"vdp_remake.escaped"}].score
execute store result score $vdp_remake vdp_remake.success run data get storage vdp_remake: w.scores[{objective:"vdp_remake.success"}].score
execute store result score $vdp_remake vdp_remake.error run data get storage vdp_remake: w.scores[{objective:"vdp_remake.error"}].score
execute store result score $vdp_remake vdp_remake.mode run data get storage vdp_remake: w.scores[{objective:"vdp_remake.mode"}].score
execute store result score $vdp_remake vdp_remake.line_start run data get storage vdp_remake: w.scores[{objective:"vdp_remake.line_start"}].score
execute store result score $vdp_remake vdp_remake.ends_with_colon run data get storage vdp_remake: w.scores[{objective:"vdp_remake.ends_with_colon"}].score
execute store result score $vdp_remake vdp_remake.zero run data get storage vdp_remake: w.scores[{objective:"vdp_remake.zero"}].score
execute store result score $vdp_remake vdp_remake.macro_argument_exist run data get storage vdp_remake: w.scores[{objective:"vdp_remake.macro_argument_exist"}].score
execute store result score $vdp_remake vdp_remake.depth run data get storage vdp_remake: w.scores[{objective:"vdp_remake.depth"}].score
execute store result score $vdp_remake vdp_remake.split_count run data get storage vdp_remake: w.scores[{objective:"vdp_remake.split_count"}].score
execute store result score $vdp_remake vdp_remake.common run data get storage vdp_remake: w.scores[{objective:"vdp_remake.common"}].score
execute store result score $vdp_remake vdp_remake.common2 run data get storage vdp_remake: w.scores[{objective:"vdp_remake.common2"}].score
execute store result score $vdp_remake vdp_remake.common3 run data get storage vdp_remake: w.scores[{objective:"vdp_remake.common3"}].score
execute store result score $vdp_remake vdp_remake.common4 run data get storage vdp_remake: w.scores[{objective:"vdp_remake.common4"}].score
execute store result score $vdp_remake vdp_remake.tick run data get storage vdp_remake: w.scores[{objective:"vdp_remake.tick"}].score
execute store result score $vdp_remake vdp_remake.continue run data get storage vdp_remake: w.scores[{objective:"vdp_remake.continue"}].score
execute store result score $vdp_remake vdp_remake.continue2 run data get storage vdp_remake: w.scores[{objective:"vdp_remake.continue2"}].score
execute store result score $vdp_remake vdp_remake.result run data get storage vdp_remake: w.scores[{objective:"vdp_remake.result"}].score
execute store result score $vdp_remake vdp_remake.selected run data get storage vdp_remake: w.scores[{objective:"vdp_remake.selected"}].score
