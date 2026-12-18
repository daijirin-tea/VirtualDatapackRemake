#> vdp_remake:json/parse/main
#
# JSONをパースします
#
# type JSONCompound = {
#   type: "object",
#   value: {key:string,value:JSONCompound}[]
# } | {
#   type: "list",
#   value: JSONCompound[]
# } | {
#   type: "string",
#   value: string
# } | {
#   type: "number",
#   value: double
# } | {
#   type: "boolean",
#   value: 1b | 0b
# } | {
#   type: "null"
# }
# type ConvertedNBT = {
#   [string]: ConvertedNBT
# } | ConvertedNBT[] | string | double | (0b | 1b) | {NULL:1L}
# @input storage vdp_remake: frames[-1].input: string | {string:string,mode:0b | 1b} - mode1は後ろの余計な文字を許す
# @output storage vdp_remake: frames[-1].output: {error:1b,message?:string} | {error:0b,value:JSONCompound,nbt:ConvertedNBT,left_part?:string}

function vdp_remake:__frame__/input
data modify storage vdp_remake: w.data.input set from storage vdp_remake: w.input

scoreboard players set $vdp_remake vdp_remake.error 0
scoreboard players set $vdp_remake vdp_remake.mode 0
execute if data storage vdp_remake: w.data.input{mode:1b} run scoreboard players set $vdp_remake vdp_remake.mode 1
execute unless data storage vdp_remake: w.data.input{} run data modify storage vdp_remake: w.data.input_trimmed set from storage vdp_remake: w.data.input
execute if data storage vdp_remake: w.data.input{} run data modify storage vdp_remake: w.data.input_trimmed set from storage vdp_remake: w.data.input.string
data remove storage vdp_remake: w.data.output.nbt

function vdp_remake:json/parse/trim_left
execute if score $vdp_remake vdp_remake.mode matches 0 run function vdp_remake:json/parse/trim_right

execute if data storage vdp_remake: w.data{input_trimmed:""} run data modify storage vdp_remake: w.data.output set value {error:1b,message:"JSON が空です"}
execute if data storage vdp_remake: w.data{input_trimmed:""} run return run function vdp_remake:json/parse/return_error

scoreboard players set $vdp_remake vdp_remake.index 0

data modify storage vdp_remake: w.data.four set string storage vdp_remake: w.data.input_trimmed 0 4
execute if data storage vdp_remake: w.data{four:"null"} run return run function vdp_remake:json/parse/return_null
execute if data storage vdp_remake: w.data{four:"true"} run return run function vdp_remake:json/parse/return_true

data modify storage vdp_remake: w.data.five set string storage vdp_remake: w.data.input_trimmed 0 5
execute if data storage vdp_remake: w.data{five:"false"} run return run function vdp_remake:json/parse/return_false

data modify storage vdp_remake: w.data.letter set string storage vdp_remake: w.data.input_trimmed 0 1
execute if data storage vdp_remake: w.data{letter:"{"} run return run function vdp_remake:json/parse/object/main
execute if data storage vdp_remake: w.data{letter:"["} run return run function vdp_remake:json/parse/list/main
execute if data storage vdp_remake: w.data{letter:"\""} run return run function vdp_remake:json/parse/string/main
execute if data storage vdp_remake: w.data{letter:"-"} run return run function vdp_remake:json/parse/number/main
execute if data storage vdp_remake: w.data{letter:"0"} run return run function vdp_remake:json/parse/number/main
execute if data storage vdp_remake: w.data{letter:"1"} run return run function vdp_remake:json/parse/number/main
execute if data storage vdp_remake: w.data{letter:"2"} run return run function vdp_remake:json/parse/number/main
execute if data storage vdp_remake: w.data{letter:"3"} run return run function vdp_remake:json/parse/number/main
execute if data storage vdp_remake: w.data{letter:"4"} run return run function vdp_remake:json/parse/number/main
execute if data storage vdp_remake: w.data{letter:"5"} run return run function vdp_remake:json/parse/number/main
execute if data storage vdp_remake: w.data{letter:"6"} run return run function vdp_remake:json/parse/number/main
execute if data storage vdp_remake: w.data{letter:"7"} run return run function vdp_remake:json/parse/number/main
execute if data storage vdp_remake: w.data{letter:"8"} run return run function vdp_remake:json/parse/number/main
execute if data storage vdp_remake: w.data{letter:"9"} run return run function vdp_remake:json/parse/number/main

data modify storage vdp_remake: w.data.output set value {error:1b,message:"予期しない値です"}
function vdp_remake:json/parse/return_error
