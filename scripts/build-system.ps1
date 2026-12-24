# Run from PowerShell. This builds only and never contacts a board.
param(
    [string] $Td = 'C:\Anlogic\TD_6.2.1_SP1_6.2.178.840\bin\td_commands_prompt.exe',
    [string] $Sdk,
    [string] $BuildrootWork,
    [ValidatePattern('^[0-9a-fA-F]{32}$')] [string] $EmmcCid,
    [ValidatePattern('^[0-9a-fA-F]{8}(-[0-9a-fA-F]{4}){3}-[0-9a-fA-F]{12}$')] [string] $DataUuid,
    [switch] $SkipFpga
)
$ErrorActionPreference = 'Stop'
Push-Location (Split-Path $PSScriptRoot)
try {
    if (!$SkipFpga) { & "$PSScriptRoot\build-fpga.ps1" -Td $Td }
    $options = @()
    if ($Sdk) { $options += "DR1_SDK=$Sdk" }
    if ($BuildrootWork) { $options += "BR_WORK=$BuildrootWork" }
    if ($EmmcCid) { $options += "EVM_EMMC_CID=$EmmcCid" }
    if ($DataUuid) { $options += "EVM_DATA_UUID=$DataUuid" }
    & wsl.exe --exec env @options bash scripts/build-system.sh
    if ($LASTEXITCODE -ne 0) { throw 'System build failed' }
} finally {
    Pop-Location
}
