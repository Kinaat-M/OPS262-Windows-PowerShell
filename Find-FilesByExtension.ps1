function Find-FilesByExtension {

    Write-Host ""
    Write-Host "===== FILE EXTENSION SEARCH ====="

    $folderPath = Read-Host "Enter a folder path"

    if (-not (Test-Path -Path $folderPath)) {
        Write-Host "The selected folder does not exist. Check the path and try again." -ForegroundColor Red
        return
    }

    $extension = Read-Host "Enter a file extension (example: .txt)"

    $matchingFiles = Get-ChildItem -Path $folderPath -File | Where-Object { $_.Extension -eq $extension }

    if ($matchingFiles.Count -eq 0) {
        Write-Host "No files with the extension $extension were found in $folderPath." -ForegroundColor Yellow
        return
    }

    $sortedFiles = $matchingFiles | Sort-Object Name

    $sortedFiles | Select-Object Name,
        @{Name = "FullPath"; Expression = { $_.FullName } },
        @{Name = "SizeKB"; Expression = { [math]::Round($_.Length / 1KB, 2) } },
        @{Name = "LastModified"; Expression = { $_.LastWriteTime } } |
        Format-Table -AutoSize

    Write-Host "$($sortedFiles.Count) $extension files were found."
}