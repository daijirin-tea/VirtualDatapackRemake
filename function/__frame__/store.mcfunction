# out_of_frame 系のスコアは呼び出し元に結果を渡すため復元対象から外す。
# 作業領域とスコアを親フレームに保存する
execute store result storage vdp_remake: w.scores[{objective:"vdp_remake.index"}].score int 1 run scoreboard players get $vdp_remake vdp_remake.index
execute store result storage vdp_remake: w.scores[{objective:"vdp_remake.start_index"}].score int 1 run scoreboard players get $vdp_remake vdp_remake.start_index
execute store result storage vdp_remake: w.scores[{objective:"vdp_remake.end_index"}].score int 1 run scoreboard players get $vdp_remake vdp_remake.end_index
execute store result storage vdp_remake: w.scores[{objective:"vdp_remake.escaped"}].score int 1 run scoreboard players get $vdp_remake vdp_remake.escaped
execute store result storage vdp_remake: w.scores[{objective:"vdp_remake.success"}].score int 1 run scoreboard players get $vdp_remake vdp_remake.success
execute store result storage vdp_remake: w.scores[{objective:"vdp_remake.error"}].score int 1 run scoreboard players get $vdp_remake vdp_remake.error
execute store result storage vdp_remake: w.scores[{objective:"vdp_remake.mode"}].score int 1 run scoreboard players get $vdp_remake vdp_remake.mode
execute store result storage vdp_remake: w.scores[{objective:"vdp_remake.line_start"}].score int 1 run scoreboard players get $vdp_remake vdp_remake.line_start
execute store result storage vdp_remake: w.scores[{objective:"vdp_remake.ends_with_colon"}].score int 1 run scoreboard players get $vdp_remake vdp_remake.ends_with_colon
execute store result storage vdp_remake: w.scores[{objective:"vdp_remake.zero"}].score int 1 run scoreboard players get $vdp_remake vdp_remake.zero
execute store result storage vdp_remake: w.scores[{objective:"vdp_remake.macro_argument_exist"}].score int 1 run scoreboard players get $vdp_remake vdp_remake.macro_argument_exist
execute store result storage vdp_remake: w.scores[{objective:"vdp_remake.depth"}].score int 1 run scoreboard players get $vdp_remake vdp_remake.depth
execute store result storage vdp_remake: w.scores[{objective:"vdp_remake.split_count"}].score int 1 run scoreboard players get $vdp_remake vdp_remake.split_count
execute store result storage vdp_remake: w.scores[{objective:"vdp_remake.common"}].score int 1 run scoreboard players get $vdp_remake vdp_remake.common
execute store result storage vdp_remake: w.scores[{objective:"vdp_remake.common2"}].score int 1 run scoreboard players get $vdp_remake vdp_remake.common2
execute store result storage vdp_remake: w.scores[{objective:"vdp_remake.common3"}].score int 1 run scoreboard players get $vdp_remake vdp_remake.common3
execute store result storage vdp_remake: w.scores[{objective:"vdp_remake.common4"}].score int 1 run scoreboard players get $vdp_remake vdp_remake.common4
execute store result storage vdp_remake: w.scores[{objective:"vdp_remake.tick"}].score int 1 run scoreboard players get $vdp_remake vdp_remake.tick
execute store result storage vdp_remake: w.scores[{objective:"vdp_remake.continue"}].score int 1 run scoreboard players get $vdp_remake vdp_remake.continue
execute store result storage vdp_remake: w.scores[{objective:"vdp_remake.continue2"}].score int 1 run scoreboard players get $vdp_remake vdp_remake.continue2
execute store result storage vdp_remake: w.scores[{objective:"vdp_remake.result"}].score int 1 run scoreboard players get $vdp_remake vdp_remake.result
execute store result storage vdp_remake: w.scores[{objective:"vdp_remake.selected"}].score int 1 run scoreboard players get $vdp_remake vdp_remake.selected

data modify storage vdp_remake: frames[-1] set from storage vdp_remake: w
