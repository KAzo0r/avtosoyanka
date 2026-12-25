param([switch]$NoBrowser)
$ErrorActionPreference='Stop'
$root=$PSScriptRoot
Set-Location $root
$local=Join-Path $root '.local'
$logs=Join-Path $root 'logs'
New-Item -ItemType Directory -Force -Path $local,$logs | Out-Null
$bins=@($env:PG_BIN)
$bins+=@(Get-ChildItem 'C:\Program Files\PostgreSQL' -Directory -ErrorAction SilentlyContinue | ForEach-Object {Join-Path $_.FullName 'bin'})
$bins+=(Join-Path $env:USERPROFILE 'Documents\Ponyatno\.local\postgres-runtime\native\bin')
$bin=$bins|Where-Object {$_ -and (Test-Path (Join-Path $_ 'pg_ctl.exe')) -and (Test-Path (Join-Path $_ 'initdb.exe'))}|Select-Object -First 1
if(!$bin){throw 'PostgreSQL runtime not found. Set PG_BIN to its bin directory.'}
$db=Join-Path $local 'db'
$pw=Join-Path $local 'db-password.txt'
if(!(Test-Path (Join-Path $db 'PG_VERSION'))){if(!(Test-Path $pw)){[guid]::NewGuid().ToString('N')|Set-Content -Encoding ascii -LiteralPath $pw}; & (Join-Path $bin 'initdb.exe') -D $db -U postgres --encoding=UTF8 --auth=scram-sha-256 "--pwfile=$pw"; if($LASTEXITCODE -ne 0){throw 'PostgreSQL initdb failed'}}
& (Join-Path $bin 'pg_ctl.exe') -D $db status | Out-Null
if($LASTEXITCODE -ne 0){& (Join-Path $bin 'pg_ctl.exe') -D $db -l (Join-Path $logs 'postgres.log') -o '-p 55443 -h 127.0.0.1' -w start; if($LASTEXITCODE -ne 0){throw 'PostgreSQL start failed'}}
function Up($url){try{return (Invoke-WebRequest -Uri $url -TimeoutSec 2 -UseBasicParsing).StatusCode -eq 200}catch{return $false}}
function Wait-Up($url){for($i=0;$i -lt 35;$i++){if(Up $url){return};Start-Sleep 1};throw "Not ready: $url"}
$server=Join-Path $root 'avto-stoyanka-server'
$web=Join-Path $root 'avto-stoyanka'
foreach($p in @($server,$web)){if(!(Test-Path (Join-Path $p 'node_modules'))){Push-Location $p;if(Test-Path 'package-lock.json'){npm ci --no-audit --no-fund}else{npm install --no-audit --no-fund};$code=$LASTEXITCODE;Pop-Location;if($code -ne 0){throw "npm failed: $p"}}}
Push-Location $server; node init-db.js; $code=$LASTEXITCODE; Pop-Location;if($code -ne 0){throw 'Database schema failed'}
if(!(Up 'http://127.0.0.1:3001/api/health')){Start-Process node.exe -ArgumentList 'server.js' -WorkingDirectory $server -WindowStyle Hidden -RedirectStandardOutput (Join-Path $logs 'server.log') -RedirectStandardError (Join-Path $logs 'server-error.log');Wait-Up 'http://127.0.0.1:3001/api/health'}
if(!(Up 'http://127.0.0.1:5173/api/health')){Start-Process node.exe -ArgumentList 'node_modules/vite/bin/vite.js','--host','127.0.0.1','--port','5173','--strictPort' -WorkingDirectory $web -WindowStyle Hidden -RedirectStandardOutput (Join-Path $logs 'web.log') -RedirectStandardError (Join-Path $logs 'web-error.log');Wait-Up 'http://127.0.0.1:5173/api/health'}
Write-Host 'AvtoStoyanka ready: http://localhost:5173' -ForegroundColor Green
if(!$NoBrowser){Start-Process 'http://localhost:5173'}
