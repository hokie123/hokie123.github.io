# Run Jekyll with the portable Ruby toolchain kept in D:\DSBdata\DSBwork\tools.
# Usage:
#   .\bin\jekyll_local.ps1 build
#   .\bin\jekyll_local.ps1 serve --host 127.0.0.1 --port 4000
param([Parameter(ValueFromRemainingArguments = $true)]$ArgsList)

$workRoot = "D:\DSBdata\DSBwork"
$tools = Join-Path $workRoot "tools"

$env:TMP = Join-Path $tools "tmp"
$env:TEMP = $env:TMP
$env:TMPDIR = (Join-Path $tools "tmp") -replace "\\", "/"
$env:GEM_HOME = Join-Path $tools "gems"
$env:GEM_PATH = "$(Join-Path $tools 'gems');$(Join-Path $tools 'ruby\lib\ruby\gems\3.3.0')"
$env:XDG_CACHE_HOME = Join-Path $tools "cache"
$env:XDG_CONFIG_HOME = Join-Path $tools "config"
$env:BUNDLE_USER_HOME = Join-Path $tools "bundle_home"
$env:BUNDLE_USER_CACHE = Join-Path $env:BUNDLE_USER_HOME "cache"
$env:BUNDLE_USER_CONFIG = Join-Path $env:BUNDLE_USER_HOME "config"
$env:BUNDLE_USER_PLUGIN = Join-Path $env:BUNDLE_USER_HOME "plugin"
$env:Path = "$(Join-Path $tools 'msys64\ucrt64\bin');$(Join-Path $tools 'msys64\usr\bin');$(Join-Path $tools 'gems\bin');$(Join-Path $tools 'ruby\bin');$env:Path"
$env:RUBYOPT = "-r$((Join-Path $workRoot 'tools\dev\bundler_patch.rb') -replace '\\', '/')"

New-Item -ItemType Directory -Force -Path $env:TMP | Out-Null

# Drop empty arguments produced by PowerShell when forwarding arguments.
$clean = @($ArgsList | Where-Object { $null -ne $_ -and "$_" -ne "" })
& bundle exec jekyll @clean
exit $LASTEXITCODE
