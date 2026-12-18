# パスのみを検索条件に含め、マクロには複合タグとして渡す
execute unless data storage mc_fs: w.input.path run return 0
data modify storage nbt_util: frames append value {}
data modify storage nbt_util: frames[-1].input set from storage mc_fs: w.input.path
function nbt_util:type/of/main
data modify storage mc_fs: w.data.type set from storage nbt_util: frames[-1].output
data remove storage nbt_util: frames[-1]
execute unless data storage mc_fs: w.data{type:"string"} run return 0

data modify storage mc_fs: w.data.key.path set from storage mc_fs: w.input.path
data modify storage mc_fs: w.data.children.parent set from storage mc_fs: w.input.path
execute if data storage mc_fs: w.input{path:""} run return 1

# 空の要素と相対移動を禁止する
data modify storage nbt_util: frames append value {input:{separator:"/"}}
data modify storage nbt_util: frames[-1].input.string set from storage mc_fs: w.input.path
function nbt_util:string/split/main
data modify storage mc_fs: w.data.parts set from storage nbt_util: frames[-1].output
data remove storage nbt_util: frames[-1]
execute if data storage mc_fs: w.data{parts:[""]} run return 0
execute if data storage mc_fs: w.data{parts:["."]} run return 0
execute if data storage mc_fs: w.data{parts:[".."]} run return 0
return 1
