#> vdp_remake:reload
#
# 仮想パックを再読込します。
#
# @output storage vdp_remake: logs: string[]

# 再読込のログを次回まで残す
data modify storage vdp_remake: frames append value {}
function vdp_remake:v_reload/main
data modify storage vdp_remake: logs set from storage vdp_remake: frames[-1].output.logs
data remove storage vdp_remake: frames[-1]
