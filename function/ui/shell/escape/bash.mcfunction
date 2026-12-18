execute if data storage mc_fs: ui{letter:"'"} run return run data modify storage mc_fs: ui.chars append value "\\'"
execute if data storage mc_fs: ui{letter:"\\"} run return run data modify storage mc_fs: ui.chars append value "\\x5c"
execute if data storage mc_fs: ui{letter:"\r"} run return run data modify storage mc_fs: ui.chars append value "\\r"
execute if data storage mc_fs: ui{letter:"\n"} run return run data modify storage mc_fs: ui.chars append value "\\n"
execute if data storage mc_fs: ui{letter:"\t"} run return run data modify storage mc_fs: ui.chars append value "\\t"
data modify storage mc_fs: ui.chars append from storage mc_fs: ui.letter
