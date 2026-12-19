execute if data storage mc_fs: ui.item{kind:"directory"} run data modify storage mc_fs: ui.parts append value "mkdir -- "
execute if data storage mc_fs: ui.item{kind:"file"} run data modify storage mc_fs: ui.parts append value "printf '%s' "
execute if data storage mc_fs: ui.item{kind:"file"} run data modify storage mc_fs: ui.parts append from storage mc_fs: ui.escaped
execute if data storage mc_fs: ui.item{kind:"file"} run data modify storage mc_fs: ui.parts append value " > "
data modify storage mc_fs: ui.parts append from storage mc_fs: ui.path
data modify storage mc_fs: ui.parts append value "; "
