param(
    [string]$targetDir
)

Start-Process powershell -ArgumentList "-NoExit", "-ExecutionPolicy Bypass", "-File `".\cleanup.ps1`" `"$targetDir`""

