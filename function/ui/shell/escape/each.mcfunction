execute if data storage mc_fs: ui{input:""} run return 0
data modify storage mc_fs: ui.letter set string storage mc_fs: ui.input 0 1
data modify storage mc_fs: ui.input set string storage mc_fs: ui.input 1
execute if data storage mc_fs: ui{filename:1b,letter:"\\"} run return run data modify storage mc_fs: ui.invalid set value 1b
execute if data storage mc_fs: ui{filename:1b,letter:":"} run return run data modify storage mc_fs: ui.invalid set value 1b
execute if data storage mc_fs: ui{filename:1b,letter:"*"} run return run data modify storage mc_fs: ui.invalid set value 1b
execute if data storage mc_fs: ui{filename:1b,letter:"?"} run return run data modify storage mc_fs: ui.invalid set value 1b
execute if data storage mc_fs: ui{filename:1b,letter:"\""} run return run data modify storage mc_fs: ui.invalid set value 1b
execute if data storage mc_fs: ui{filename:1b,letter:"<"} run return run data modify storage mc_fs: ui.invalid set value 1b
execute if data storage mc_fs: ui{filename:1b,letter:">"} run return run data modify storage mc_fs: ui.invalid set value 1b
execute if data storage mc_fs: ui{filename:1b,letter:"|"} run return run data modify storage mc_fs: ui.invalid set value 1b
execute if data storage mc_fs: ui{letter:"\u0000"} run return run data modify storage mc_fs: ui.invalid set value 1b
execute if data storage mc_fs: ui.request{shell:"ps"} run function mc_fs:ui/shell/escape/ps
execute if data storage mc_fs: ui.request{shell:"bash"} run function mc_fs:ui/shell/escape/bash
return run function mc_fs:ui/shell/escape/each
