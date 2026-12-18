function vdp_remake:json/parse/object/remove_whitespace

data remove storage vdp_remake: w.data.letter
execute store success score $vdp_remake vdp_remake.success run data modify storage vdp_remake: w.data.letter set string storage vdp_remake: w.data.input_copy 0 1
execute if score $vdp_remake vdp_remake.success matches 0 run data modify storage vdp_remake: w.data.output set value {error:1b,message:"オブジェクトの解析に失敗しました"}
execute if score $vdp_remake vdp_remake.success matches 0 run return run function vdp_remake:json/parse/return_error
execute if score $vdp_remake vdp_remake.ends_with_colon matches 1 if data storage vdp_remake: w.data{letter:"}"} run data modify storage vdp_remake: w.data.output set value {error:1b,message:"オブジェクトの解析に失敗しました"}
execute if score $vdp_remake vdp_remake.ends_with_colon matches 1 if data storage vdp_remake: w.data{letter:"}"} run return run function vdp_remake:json/parse/return_error
execute if data storage vdp_remake: w.data{letter:"}"} run data modify storage vdp_remake: w.data.input_copy set string storage vdp_remake: w.data.input_copy 1
execute if data storage vdp_remake: w.data{letter:"}"} run return run function vdp_remake:json/parse/object/object_end

data modify storage vdp_remake: w.data.property set value {}

# キー
function vdp_remake:json/parse/string/object_key_main
execute if score $vdp_remake vdp_remake.error matches 1 run data modify storage vdp_remake: w.data.output set value {error:1b,message:"オブジェクトの解析に失敗しました"}
execute if score $vdp_remake vdp_remake.error matches 1 run return run function vdp_remake:json/parse/return_error

data modify storage vdp_remake: w.data.property.key set from storage vdp_remake: w.data.key

data modify storage vdp_remake: util set value {}
data modify storage vdp_remake: util.input set from storage vdp_remake: w.data.property.key
data modify storage nbt_util: frames append from storage vdp_remake: util
function nbt_util:string/quote/main
data modify storage vdp_remake: util set from storage nbt_util: frames[-1]
data remove storage nbt_util: frames[-1]
data modify storage vdp_remake: w.data.quoted_key set from storage vdp_remake: util.output

function vdp_remake:json/parse/object/remove_whitespace

data remove storage vdp_remake: w.data.letter
execute store success score $vdp_remake vdp_remake.success run data modify storage vdp_remake: w.data.letter set string storage vdp_remake: w.data.input_copy 0 1
execute if score $vdp_remake vdp_remake.success matches 0 run data modify storage vdp_remake: w.data.output set value {error:1b,message:"オブジェクトの解析に失敗しました"}
execute if score $vdp_remake vdp_remake.success matches 0 run return run function vdp_remake:json/parse/return_error
execute unless data storage vdp_remake: w.data{letter:":"} run data modify storage vdp_remake: w.data.output set value {error:1b,message:"オブジェクトの解析に失敗しました"}
execute unless data storage vdp_remake: w.data{letter:":"} run return run function vdp_remake:json/parse/return_error
data modify storage vdp_remake: w.data.input_copy set string storage vdp_remake: w.data.input_copy 1

# 値
function vdp_remake:__frame__/store
data modify storage vdp_remake: temporary set from storage vdp_remake: w
data modify storage vdp_remake: w set value {input:{mode:1b}}
data modify storage vdp_remake: w.input.string set from storage vdp_remake: temporary.data.input_copy
data modify storage vdp_remake: frames append from storage vdp_remake: w
function vdp_remake:json/parse/main
data modify storage vdp_remake: temporary set from storage vdp_remake: w
data remove storage vdp_remake: frames[-1]
function vdp_remake:__frame__/load

execute if data storage vdp_remake: temporary.output{error:1b} run data modify storage vdp_remake: w.data.output set from storage vdp_remake: temporary.output
execute if data storage vdp_remake: temporary.output{error:1b} run return run function vdp_remake:json/parse/return

data modify storage vdp_remake: w.data.input_copy set from storage vdp_remake: temporary.output.left_part
data modify storage vdp_remake: w.data.property.value set from storage vdp_remake: temporary.output.value
data remove storage vdp_remake: w.data.nbt_value
data modify storage vdp_remake: w.data.nbt_value set from storage vdp_remake: temporary.output.nbt
function vdp_remake:json/parse/object/set_nbt with storage vdp_remake: w.data

function vdp_remake:json/parse/object/remove_whitespace

data remove storage vdp_remake: w.data.letter
execute store success score $vdp_remake vdp_remake.success run data modify storage vdp_remake: w.data.letter set string storage vdp_remake: w.data.input_copy 0 1
execute if score $vdp_remake vdp_remake.success matches 0 run data modify storage vdp_remake: w.data.output set value {error:1b,message:"オブジェクトの解析に失敗しました"}
execute if score $vdp_remake vdp_remake.success matches 0 run return run function vdp_remake:json/parse/return_error
execute unless data storage vdp_remake: w.data{letter:"}"} unless data storage vdp_remake: w.data{letter:","} run data modify storage vdp_remake: w.data.output set value {error:1b,message:"オブジェクトの解析に失敗しました"}
execute unless data storage vdp_remake: w.data{letter:"}"} unless data storage vdp_remake: w.data{letter:","} run return run function vdp_remake:json/parse/return_error
scoreboard players set $vdp_remake vdp_remake.ends_with_colon 0
execute if data storage vdp_remake: w.data{letter:","} run data modify storage vdp_remake: w.data.input_copy set string storage vdp_remake: w.data.input_copy 1
execute if data storage vdp_remake: w.data{letter:","} run scoreboard players set $vdp_remake vdp_remake.ends_with_colon 1

function vdp_remake:json/parse/object/loop
