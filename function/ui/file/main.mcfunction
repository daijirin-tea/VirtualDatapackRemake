#> mc_fs:ui/file/main
#
# 本文を表示し、文字列だけ編集を許可します。
#
# @input storage mc_fs: ui.view.key: {path:string}
# @output storage mc_fs: sessions: compound

function mc_fs:ui/content/main
function mc_fs:ui/remember with storage mc_fs: ui
function mc_fs:ui/header
tellraw @s [{text:"本文  ",color:"gray"},{nbt:"ui.content",storage:"mc_fs:",interpret:false}]

function mc_fs:ui/navigation with storage mc_fs: ui.view
function mc_fs:ui/tools with storage mc_fs: ui.view
