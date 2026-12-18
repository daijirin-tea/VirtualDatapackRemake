$tellraw @s [{text:"$(branch)",color:"#7a8790",click_event:{action:"run_command",command:"trigger mc_fs.ui set $(code)"}},{nbt:"ui.line.key.path",storage:"mc_fs:",color:"$(color)"}]
