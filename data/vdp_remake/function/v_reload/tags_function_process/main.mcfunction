#> vdp_remake:v_reload/tags_function_process/main
#
# v_reloadの`tags/function/`処理
#
# type Item = {
#   type: "file",
#   name: string, //拡張子前
#   extension: string, //.含む
#   value: string
# } | {
#   type: "directory",
#   name: string,
#   items: [Item]
# }
# @input storage vdp_remake: frames[-1].input: {items:Item[],path:string,path2:string,datapack_path:string,loaded_copy:any} - loaded_copyはmain.mcdocを参照
# @output storage vdp_remake: frames[-1].output: {logs:string[]}

function vdp_remake:__frame__/input
data modify storage vdp_remake: w.data.input set from storage vdp_remake: w.input

data modify storage vdp_remake: w.data.loaded_copy set from storage vdp_remake: w.data.input.loaded_copy

data modify storage vdp_remake: w.data.output set value {logs:[]}

data modify storage vdp_remake: w.data.items set from storage vdp_remake: w.data.input.items
function vdp_remake:v_reload/tags_function_process/each

data modify storage vdp_remake: w.output set from storage vdp_remake: w.data.output
function vdp_remake:__frame__/output
function vdp_remake:reset_score
