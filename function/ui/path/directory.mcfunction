$data modify storage mc_fs: ui.view.commands."$(code)" set value {op:"jump"}
$data modify storage mc_fs: ui.view.commands."$(code)".path set from storage mc_fs: w.data.key.path
$data modify storage mc_fs: w.output prepend value {text:"",color:"yellow",extra:[{text:"/"}],click_event:{action:"run_command",command:"trigger mc_fs.ui set $(code)"},hover_event:{action:"show_text",value:"このフォルダーに移動"}}
data modify storage mc_fs: w.data.code set compute default integer {type:"sub",left:{type:"storage",storage:"mc_fs:",path:"w.data.code"},right:1}
