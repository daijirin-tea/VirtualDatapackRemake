scoreboard objectives add mc_fs.success dummy

# 初回だけルートを作成し、再読込時は保存内容を維持する
execute unless data storage mc_fs: entries run data modify storage mc_fs: entries set value [{path:"",kind:"directory"}]
