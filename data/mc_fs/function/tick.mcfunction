# 画面を開いたプレイヤーのクリックだけを処理する
execute as @a[scores={mc_fs.ui=1..}] run function mc_fs:ui/trigger
execute as @a[scores={mc_fs.ui=..-1}] run function mc_fs:ui/trigger
