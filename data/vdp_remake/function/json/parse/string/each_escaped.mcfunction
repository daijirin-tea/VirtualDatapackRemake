scoreboard players set $vdp_remake vdp_remake.escaped 0

scoreboard players add $vdp_remake vdp_remake.index 1
data remove storage vdp_remake: w.data.letter
execute store success score $vdp_remake vdp_remake.success run data modify storage vdp_remake: w.data.letter set string storage vdp_remake: w.data.input_copy 0 1
execute if score $vdp_remake vdp_remake.success matches 0 run return run scoreboard players set $vdp_remake vdp_remake.error 1
data modify storage vdp_remake: w.data.input_copy set string storage vdp_remake: w.data.input_copy 1

execute unless data storage vdp_remake: w.data{letter:"\""} unless data storage vdp_remake: w.data{letter:"\\"} unless data storage vdp_remake: w.data{letter:"/"} unless data storage vdp_remake: w.data{letter:"b"} unless data storage vdp_remake: w.data{letter:"f"} unless data storage vdp_remake: w.data{letter:"n"} unless data storage vdp_remake: w.data{letter:"r"} unless data storage vdp_remake: w.data{letter:"t"} unless data storage vdp_remake: w.data{letter:"u"} run return run scoreboard players set $vdp_remake vdp_remake.error 1

# \" \\ \b \f \n \r \t
execute unless data storage vdp_remake: w.data{letter:"/"} unless data storage vdp_remake: w.data{letter:"u"} run return run function vdp_remake:json/parse/string/each

# \u
execute if data storage vdp_remake: w.data{letter:"u"} run return run function vdp_remake:json/parse/string/each_unicode

# \/
execute store result storage vdp_remake: w.data.start_index int 1 run scoreboard players get $vdp_remake vdp_remake.start_index
execute store result storage vdp_remake: w.data.index_minus_2 int 1 run scoreboard players remove $vdp_remake vdp_remake.index 2
scoreboard players add $vdp_remake vdp_remake.index 2
function vdp_remake:json/parse/string/each_escaped_slash with storage vdp_remake: w.data

function vdp_remake:json/parse/string/each
