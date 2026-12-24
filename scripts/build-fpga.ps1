param([string] $Td = 'C:\Anlogic\TD_6.2.1_SP1_6.2.178.840\bin\td_commands_prompt.exe')
$ErrorActionPreference = 'Stop'
$repo = Split-Path $PSScriptRoot
$log = Join-Path $repo 'build\td.log'
New-Item -ItemType Directory -Force -Path (Join-Path $repo 'build') | Out-Null
Push-Location (Join-Path $repo 'hw')
try {
    Write-Output "Building HZ_DR1_B2B with Tang Dynasty. Log in $log"
    & $Td build.tcl | Out-File -Encoding utf8 -FilePath $log
    if ($LASTEXITCODE -ne 0 -or !(Select-String -LiteralPath $log -SimpleMatch 'BUILD OK:' -Quiet) -or
        !(Test-Path -LiteralPath '..\build\HZ_DR1_B2B.bit')) {
        Get-Content -LiteralPath $log -Tail 16
        throw 'FPGA build failed'
    }
    $summary = Get-Content -LiteralPath '..\build\HZ_DR1_B2B_phy.ts' -Raw
    Write-Output $summary
    foreach ($metric in 'SWNS','HWNS') {
        if ($summary -notmatch "$metric\s*:\s*(-?\d+(?:\.\d+)?)ns" -or [double]$Matches[1] -lt 0) {
            throw "Missing or failing $metric timing"
        }
    }
} finally {
    Pop-Location
}
