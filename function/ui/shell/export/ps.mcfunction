data modify storage mc_fs: ui.parts append value "$p=[IO.Path]::Combine($base,"
data modify storage mc_fs: ui.parts append from storage mc_fs: ui.path
data modify storage mc_fs: ui.parts append value "); "
execute if data storage mc_fs: ui.item{kind:"directory"} run return run data modify storage mc_fs: ui.parts append value "if(Test-Path -LiteralPath $p){throw $p}; [void][IO.Directory]::CreateDirectory($p); "
data modify storage mc_fs: ui.parts append value "$f=[IO.File]::Open($p,'CreateNew'); try{$b=$u.GetBytes("
data modify storage mc_fs: ui.parts append from storage mc_fs: ui.escaped
data modify storage mc_fs: ui.parts append value "); $f.Write($b,0,$b.Length)}finally{$f.Dispose()}; "
