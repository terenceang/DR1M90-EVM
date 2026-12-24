# Make a local Explorer shortcut without copying the vendor package.
param([string] $Reference = (Join-Path $PSScriptRoot '..\..\HZ-DR1_EVM_Reference'))
$ErrorActionPreference = 'Stop'
$target = Get-Item -LiteralPath $Reference
if (-not $target.PSIsContainer) { throw "Expected a reference directory" }
$folder = New-Item -ItemType Directory -Force -Path (Join-Path $PSScriptRoot '..\vendor')
$link = Join-Path $folder.FullName 'HZ-DR1_EVM_Reference.lnk'
$shell = New-Object -ComObject WScript.Shell
$shortcut = $shell.CreateShortcut($link)
$shortcut.TargetPath = $target.FullName
$shortcut.Description = 'HZ-DR1-EVM vendor reference (treat as read-only)'
$shortcut.Save()
if ($shell.CreateShortcut($link).TargetPath -ne $target.FullName) { throw "Shortcut verification failed" }
Write-Output "$link -> $($target.FullName)"
