param(
    [string]$targetDir
)

if (-not (Test-Path $targetDir)) {
    Write-Host "Папка не існує: $targetDir"
    exit
}

# Видалення порожніх файлів
Get-ChildItem -Path $targetDir -Recurse -File | Where-Object { $_.Length -eq 0 } | Remove-Item -Force
Write-Host "Порожні файли видалено."

# Видалення порожніх папок
Get-ChildItem -Path $targetDir -Recurse -Directory | Where-Object { -not (Get-ChildItem $_.FullName) } | Remove-Item -Force
Write-Host "Порожні папки видалено."
