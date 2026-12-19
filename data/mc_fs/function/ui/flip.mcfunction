$execute if data storage mc_fs: ui.view.opened[$(target)] run return run data remove storage mc_fs: ui.view.opened[$(target)]
data modify storage mc_fs: ui.view.opened append from storage mc_fs: ui.target
