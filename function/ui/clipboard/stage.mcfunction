data modify storage mc_fs: ui.batch.item set from storage mc_fs: ui.batch.pending[0]
data remove storage mc_fs: ui.batch.pending[0]
execute unless data storage mc_fs: ui.batch.item{kind:"file"} unless data storage mc_fs: ui.batch.item{kind:"directory"} run return 0
execute if data storage mc_fs: ui.batch.item{kind:"file"} unless data storage mc_fs: ui.batch.item.content run return 0
execute if data storage mc_fs: ui.batch.item{kind:"directory"} if data storage mc_fs: ui.batch.item.content run return 0
execute unless data storage mc_fs: ui.batch.item.path run return 0
execute if data storage mc_fs: ui.batch.item{path:""} run return 0

# 入力が文字列であることを確認し、貼り付け先を付ける
data modify storage nbt_util: frames append value {}
data modify storage nbt_util: frames[-1].input set from storage mc_fs: ui.batch.item.path
function nbt_util:type/of/main
data modify storage mc_fs: ui.batch.type set from storage nbt_util: frames[-1].output
data remove storage nbt_util: frames[-1]
execute unless data storage mc_fs: ui.batch{type:"string"} run return 0
data modify storage nbt_util: frames append value {input:[]}
execute unless data storage mc_fs: ui.view.key{path:""} run data modify storage nbt_util: frames[-1].input append from storage mc_fs: ui.view.key.path
execute unless data storage mc_fs: ui.view.key{path:""} run data modify storage nbt_util: frames[-1].input append value "/"
data modify storage nbt_util: frames[-1].input append from storage mc_fs: ui.batch.item.path
function nbt_util:string/join/main
data modify storage mc_fs: ui.batch.key.path set from storage nbt_util: frames[-1].output
data remove storage nbt_util: frames[-1]

data modify storage mc_fs: frames append value {}
data modify storage mc_fs: frames[-1].input set from storage mc_fs: ui.batch.key
function mc_fs:exists/main
data modify storage mc_fs: ui.batch.check set from storage mc_fs: frames[-1].output
data remove storage mc_fs: frames[-1]
execute unless data storage mc_fs: ui.batch.check{ok:1b} run return 0
execute if data storage mc_fs: ui.batch.check{exists:1b} run return run data modify storage mc_fs: ui.result.error set value "already_exists"

data modify storage nbt_util: frames append value {input:{separator:"/"}}
data modify storage nbt_util: frames[-1].input.string set from storage mc_fs: ui.batch.key.path
function nbt_util:string/split/main
data modify storage mc_fs: ui.batch.parts set from storage nbt_util: frames[-1].output
data remove storage nbt_util: frames[-1]
execute store result storage mc_fs: ui.batch.length int 1 run data get storage mc_fs: ui.batch.parts[-1]
data modify storage mc_fs: ui.batch.length set compute default integer {type:"add",inputs:[{type:"storage",storage:"mc_fs:",path:"ui.batch.length"},1]}
data modify storage mc_fs: ui.batch.parent set value {path:"",kind:"directory"}
function mc_fs:ui/clipboard/parent with storage mc_fs: ui.batch
execute store result storage mc_fs: ui.batch.valid byte 1 run function mc_fs:ui/clipboard/check with storage mc_fs: ui.batch
execute unless data storage mc_fs: ui.batch{valid:1b} run return run data modify storage mc_fs: ui.result.error set value "missing_parent"
data modify storage mc_fs: ui.batch.item.path set from storage mc_fs: ui.batch.key.path
data modify storage mc_fs: ui.batch.item.parent set from storage mc_fs: ui.batch.parent.path
data modify storage mc_fs: ui.batch.ready append from storage mc_fs: ui.batch.item
execute if data storage mc_fs: ui.batch.pending[0] run return run function mc_fs:ui/clipboard/stage
data modify storage mc_fs: ui.result set value {ok:1b}
