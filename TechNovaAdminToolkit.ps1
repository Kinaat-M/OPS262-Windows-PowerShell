
Write-Host "========================================="
Write-Host " TECHNOVA ADMINISTRATION TOOLKIT"
Write-Host "========================================="
Write-Host "1. Display basic computer information"
Write-Host "2. Display logged-in user and current date"
Write-Host "3. View running processes"
Write-Host "4. Search for a process"
Write-Host "5. View Windows services"
Write-Host "6. Display running or stopped services"
Write-Host "7. Explore a folder"
Write-Host "8. Search for files by extension"
Write-Host "9. Run complete system summary"
Write-Host "10. Display PowerShell Help"
Write-Host "0. Exit"

$choice = Read-Host "Enter your menu option"

function Show-SystemIdentity
{

}

function Show-ProcessMonitor
{

}

function Show-ServiceMonitor
{

}

function Show-FolderExplorer
{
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

}

function Find-FilesByExtension
{

}

function Show-SystemSummary
{

}

switch ($choice)
{
    "1" { Show-SystemIdentity }

    "2" { Show-SystemIdentity }

    "3" { Show-ProcessMonitor }

    "4" { Show-ProcessMonitor }

    "5" { Show-ServiceMonitor }

    "6" { Show-ServiceMonitor }

    "7" { Show-FolderExplorer }

    "8" { Find-FilesByExtension }

    "9" { Show-SystemSummary }

    "10" { Get-Help }

    "0" { Exit }

    Default
    {
        Write-Host "Invalid selection."
    }
}

do
{
    # Display menu
    # Read user input
    # Run selected task

}
while ($choice -ne "0")

Read-Host "Press Enter to return to the menu"
