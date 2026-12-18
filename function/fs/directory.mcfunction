# 親の未処理パスと項目を保存し、子の一覧だけを受け取る
data modify storage vdp_remake: w.data.item.type set value "directory"
function vdp_remake:__frame__/store
data modify storage vdp_remake: frames append value {}
data modify storage vdp_remake: frames[-1].input set from storage vdp_remake: frames[-2].data.key
function vdp_remake:fs/main
data modify storage vdp_remake: frames[-2].data.item.items set from storage vdp_remake: frames[-1].output
data remove storage vdp_remake: frames[-1]
function vdp_remake:__frame__/load
data modify storage vdp_remake: w.output append from storage vdp_remake: w.data.item
