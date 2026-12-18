data remove storage vdp_remake: w.data.split_result_first
execute store success score $vdp_remake vdp_remake.success run data modify storage vdp_remake: w.data.split_result_first set from storage vdp_remake: w.data.split_result[0].argument
data modify storage vdp_remake: w.data.split_result_second set from storage vdp_remake: w.data.split_result[1].argument
data modify storage vdp_remake: w.data.split_result_third set from storage vdp_remake: w.data.split_result[2].argument
data modify storage vdp_remake: w.data.split_result_fifth set from storage vdp_remake: w.data.split_result[4].argument
execute if score $vdp_remake vdp_remake.success matches 0 run return 1
execute if data storage vdp_remake: w.data{split_result_first:"if"} run data modify storage vdp_remake: w.data.split_result_first set value "if/unless"
execute if data storage vdp_remake: w.data{split_result_first:"unless"} run data modify storage vdp_remake: w.data.split_result_first set value "if/unless"

execute if data storage vdp_remake: w.data{split_result_first:"align"} run return run function vdp_remake:mcfunction/may_include_function/execute/remove_2
execute if data storage vdp_remake: w.data{split_result_first:"anchored"} run return run function vdp_remake:mcfunction/may_include_function/execute/remove_2
execute if data storage vdp_remake: w.data{split_result_first:"as"} run return run function vdp_remake:mcfunction/may_include_function/execute/remove_2
execute if data storage vdp_remake: w.data{split_result_first:"at"} run return run function vdp_remake:mcfunction/may_include_function/execute/remove_2
execute if data storage vdp_remake: w.data{split_result_first:"facing",split_result_second:"entity"} run return run function vdp_remake:mcfunction/may_include_function/execute/remove_4
execute if data storage vdp_remake: w.data{split_result_first:"facing"} run return run function vdp_remake:mcfunction/may_include_function/execute/remove_4
execute if data storage vdp_remake: w.data{split_result_first:"in"} run return run function vdp_remake:mcfunction/may_include_function/execute/remove_2
execute if data storage vdp_remake: w.data{split_result_first:"on"} run return run function vdp_remake:mcfunction/may_include_function/execute/remove_2
execute if data storage vdp_remake: w.data{split_result_first:"positioned",split_result_second:"as"} run return run function vdp_remake:mcfunction/may_include_function/execute/remove_3
execute if data storage vdp_remake: w.data{split_result_first:"positioned",split_result_second:"over"} run return run function vdp_remake:mcfunction/may_include_function/execute/remove_3
execute if data storage vdp_remake: w.data{split_result_first:"positioned"} run return run function vdp_remake:mcfunction/may_include_function/execute/remove_4
execute if data storage vdp_remake: w.data{split_result_first:"rotated",split_result_second:"as"} run return run function vdp_remake:mcfunction/may_include_function/execute/remove_3
execute if data storage vdp_remake: w.data{split_result_first:"rotated"} run return run function vdp_remake:mcfunction/may_include_function/execute/remove_3
execute if data storage vdp_remake: w.data{split_result_first:"summon"} run return run function vdp_remake:mcfunction/may_include_function/execute/remove_2
execute if data storage vdp_remake: w.data{split_result_first:"store",split_result_third:"block"} run return run function vdp_remake:mcfunction/may_include_function/execute/remove_9
execute if data storage vdp_remake: w.data{split_result_first:"store",split_result_third:"bossbar"} run return run function vdp_remake:mcfunction/may_include_function/execute/remove_5
execute if data storage vdp_remake: w.data{split_result_first:"store",split_result_third:"entity"} run return run function vdp_remake:mcfunction/may_include_function/execute/remove_7
execute if data storage vdp_remake: w.data{split_result_first:"store",split_result_third:"score"} run return run function vdp_remake:mcfunction/may_include_function/execute/remove_5
execute if data storage vdp_remake: w.data{split_result_first:"store",split_result_third:"storage"} run return run function vdp_remake:mcfunction/may_include_function/execute/remove_7
execute if data storage vdp_remake: w.data{split_result_first:"if/unless",split_result_second:"biome"} run return run function vdp_remake:mcfunction/may_include_function/execute/remove_6
execute if data storage vdp_remake: w.data{split_result_first:"if/unless",split_result_second:"block"} run return run function vdp_remake:mcfunction/may_include_function/execute/remove_6
execute if data storage vdp_remake: w.data{split_result_first:"if/unless",split_result_second:"blocks"} run return run function vdp_remake:mcfunction/may_include_function/execute/remove_12
execute if data storage vdp_remake: w.data{split_result_first:"if/unless",split_result_second:"data",split_result_third:"block"} run return run function vdp_remake:mcfunction/may_include_function/execute/remove_7
execute if data storage vdp_remake: w.data{split_result_first:"if/unless",split_result_second:"data",split_result_third:"entity"} run return run function vdp_remake:mcfunction/may_include_function/execute/remove_5
execute if data storage vdp_remake: w.data{split_result_first:"if/unless",split_result_second:"data",split_result_third:"storage"} run return run function vdp_remake:mcfunction/may_include_function/execute/remove_5
execute if data storage vdp_remake: w.data{split_result_first:"if/unless",split_result_second:"dimension"} run return run function vdp_remake:mcfunction/may_include_function/execute/remove_3
execute if data storage vdp_remake: w.data{split_result_first:"if/unless",split_result_second:"entity"} run return run function vdp_remake:mcfunction/may_include_function/execute/remove_3
execute if data storage vdp_remake: w.data{split_result_first:"if/unless",split_result_second:"function"} run data modify storage vdp_remake: w.data.output set value 1b
execute if data storage vdp_remake: w.data{split_result_first:"if/unless",split_result_second:"function"} run return run scoreboard players set $vdp_remake vdp_remake.continue 0
execute if data storage vdp_remake: w.data{split_result_first:"if/unless",split_result_second:"items",split_result_third:"block"} run return run function vdp_remake:mcfunction/may_include_function/execute/remove_8
execute if data storage vdp_remake: w.data{split_result_first:"if/unless",split_result_second:"items",split_result_third:"entity"} run return run function vdp_remake:mcfunction/may_include_function/execute/remove_6
execute if data storage vdp_remake: w.data{split_result_first:"if/unless",split_result_second:"loaded"} run return run function vdp_remake:mcfunction/may_include_function/execute/remove_5
execute if data storage vdp_remake: w.data{split_result_first:"if/unless",split_result_second:"predicate"} run return run function vdp_remake:mcfunction/may_include_function/execute/remove_3
execute if data storage vdp_remake: w.data{split_result_first:"if/unless",split_result_second:"score",split_result_fifth:"matches"} run return run function vdp_remake:mcfunction/may_include_function/execute/remove_6
execute if data storage vdp_remake: w.data{split_result_first:"if/unless",split_result_second:"score"} run return run function vdp_remake:mcfunction/may_include_function/execute/remove_7
execute if data storage vdp_remake: w.data{split_arguments:"run"} run return run function vdp_remake:mcfunction/may_include_function/execute/run

data modify storage vdp_remake: w.data.output set value 0b
scoreboard players set $vdp_remake vdp_remake.continue 0
