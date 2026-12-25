$root=$PSScriptRoot
$psql=Join-Path $root '.local\psql\psql.exe'
if(!(Test-Path $psql)){$cmd=Get-Command psql.exe -ErrorAction SilentlyContinue;if($cmd){$psql=$cmd.Source}}
if(!(Test-Path $psql)){Set-Location (Join-Path $root 'avto-stoyanka-server');node sql.js;Read-Host 'Press Enter to close';return}
$pw=Join-Path $root '.local\db-password.txt'
if(Test-Path $pw){$env:PGPASSWORD=(Get-Content -LiteralPath $pw -Raw).Trim()}
try{& $psql -h 127.0.0.1 -p 55443 -U postgres -d stoyanka -c 'SELECT * FROM sessiyalar;'; & $psql -h 127.0.0.1 -p 55443 -U postgres -d stoyanka}finally{Remove-Item Env:PGPASSWORD -ErrorAction SilentlyContinue}
