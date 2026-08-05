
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
   $computerName = $env:COMPUTERNAME
   $currentUser = $env:USERNAME
   $osInfo = Get-CimInstance Win32_OperatingSystem
   $currentDate = Get-Date -Format "dd MMMM yyyy HH:mm:ss"
   $bootTime = $osInfo.LastBootUpTime
   Write-Host "============================================"
   Write-Host "         SYSTEM IDENTITY"
   Write-Host "============================================"
   Write-Host "Computer Name    : $computerName"
   Write-Host "Current User     : $currentUser"
   Write-Host "Operating System : $($osInfo.Caption)"
   Write-Host "Architecture     : $($osInfo.OSArchitecture)"
   Write-Host "Current Date     : $currentDate"
   Write-Host "Last Boot Time   : $bootTime"
   Write-Host "============================================"
}

function Show-ProcessMonitor
{
    Clear-Host
    Write-Host "============================================" -ForegroundColor Cyan
    Write-Host "             PROCESS MONITOR                " -ForegroundColor Cyan
    Write-Host "============================================" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "1. Display and Sort Processes"
    Write-Host "2. Search for a Process"
    Write-Host ""
    
    $choice = Read-Host "Select an option (1 or 2)"

    switch ($choice) {
        "1" {

            Write-Host "`nChoose sorting option:" -ForegroundColor Yellow
            Write-Host "1. Sort Alphabetically by Process Name"
            Write-Host "2. Sort by Process ID (PID)"
            Write-Host "3. Sort by CPU Usage"
            $sortChoice = Read-Host "Enter choice (1-3)"


            $limitInput = Read-Host "How many processes should be displayed?"
            [int]$limit = 0
            
            if (-not [int]::TryParse($limitInput, [ref]$limit) -or $limit -le 0) {
                Write-Host "`nInvalid count entered. Showing top 10 processes by default." -ForegroundColor Yellow
                $limit = 10
            }

            Write-Host "`nFetching process list...`n" -ForegroundColor Green
            
            switch ($sortChoice) {
                "1" { 
                    Get-Process | Sort-Object -Property ProcessName | Select-Object -First $limit -Property ProcessName, Id, CPU | Format-Table -AutoSize 
                }
                "2" { 
                    Get-Process | Sort-Object -Property Id | Select-Object -First $limit -Property ProcessName, Id, CPU | Format-Table -AutoSize 
                }
                "3" { 
                    Get-Process | Sort-Object -Property CPU -Descending | Select-Object -First $limit -Property ProcessName, Id, CPU | Format-Table -AutoSize 
                }
                default { 
                    Write-Host "Invalid sort selection. Sorting by Process Name by default." -ForegroundColor Yellow
                    Get-Process | Sort-Object -Property ProcessName | Select-Object -First $limit -Property ProcessName, Id, CPU | Format-Table -AutoSize 
                }
            }
        }

        "2" 
        {
            $searchTerm = Read-Host "`nEnter the process name to search for"

            if ([string]::IsNullOrWhiteSpace($searchTerm)) {
                Write-Host "Search term cannot be empty." -ForegroundColor Red
                return
            }


            $results = Get-Process -Name "*$searchTerm*" -ErrorAction SilentlyContinue

            if ($results) {
                Write-Host "`nMatching Process(es) Found:" -ForegroundColor Green
                $results | Select-Object -Property ProcessName, Id, CPU | Format-Table -AutoSize
            } else {

                Write-Host "`nNo matching process found with the name '$searchTerm'." -ForegroundColor Red
            }
        }

        default {
            Write-Host "`nInvalid choice. Returning to menu." -ForegroundColor Red
        }
    }

    Write-Host ""
    Read-Host "Press Enter to return to the main menu..."
}

function Show-ServiceMonitor
{
Write-Host ""
Write-Host "========================="
Write-Host " Windows Service Monitor"
Write-Host "========================="
Write-Host "1. Display all services"
Write-Host "2. Display running services"
Write-Host "3. Display stopped services"
Write-Host "4. Search for a service"
Write-Host "========================="

$serviceChoice = Read-Host "Select an option"

if ($serviceChoice -eq "1") {

Get-Service |
Sort-Object Name |
Select-Object Name, DisplayName, Status |
Format-Table -AutoSize

}

elseif ($serviceChoice -eq "2") {

Get-Service |
Where-Object {$_.Status -eq "Running"} |
Sort-Object Name |
Select-Object Name, DisplayName, Status |
Format-Table -Autosize

}

elseif ($serviceChoice -eq "3") {

Get-Service |
Where-Object {$_.Status -eq "Stopped"} |
Sort-Object Name |
Select-Object Name, DisplayName, Status |
Format-Table -AutoSize

}

elseif ($serviceChoice -eq "4") {

$searchService = Read-Host "Enter the service name or keyword"

$results = Get-Service |
Where-Object {
$_.Name -like "*$searchService*" -or
$_.Displayname -like "*$searchService*"
} |
Sort-Object Name |
Select-Object Name, DisplayName, Status 


if ($null -ne $results) {
$results | Format-Table -AutoSize
}
else {

Write-Host "No matching service was found."

}
}
}
}

function Show-FolderExplorer
{
    Write-Host ""
    Write-Host "==========================================="
    Write-Host "          FOLDER EXPLORER"
    Write-Host "==========================================="

    $folderPath = Read-Host "Enter a folder path"

 if (Test-Path $folderPath) {

    Get-ChildItem -Path $folderPath |
Sort-Object Name |
Select-Object `
Name,
@{
    Name = "Item Type"
    Expression = {
        if ($_.PSIsContainer) {
            "Folder"
        }
        else {
            "File"
        }
    }
},
@{
    Name = "File Size (KB)"
    Expression = {
        if ($_.PSIsContainer) {
            "-"
        }
        else {
            [math]::Round($_.Length / 1KB, 2)
        }
    }
},
LastWriteTime |
Format-Table -AutoSize

Write-Host ""
Write-Host "Total Items Found: $((Get-ChildItem -Path $folderPath).Count)" -ForegroundColor Green

}
else {

    Write-Host "The selected folder does not exist. Check the path and try again." -ForegroundColor Red

}
}
}

function Find-FilesByExtension
{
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

function Show-SystemSummary
{
   $computerName = $env:COMPUTERNAME
   $currentUser = $env:USERNAME
   $osInfo = Get-CimInstance Win32_OperatingSystem
   $currentDate = Get-Date -Format "dd MMMM yyyy HH:mm:ss"
   $allProcesses = Get-Process
   $totalProcesses = $allProcesses.Count
   $allServices = Get-Service
   $totalServices = $allServices.Count
   $runningServices = ($allServices | Where-Object { $_.Status -eq "Running" }).Count
   $stoppedServices = ($allServices | Where-Object { $_.Status -eq "Stopped" }).Count
   Write-Host "============================================"
   Write-Host "SYSTEM SUMMARY"
   Write-Host "============================================"
   Write-Host ""
   Write-Host "GENERAL INFORMATION"
   Write-Host "-------------------"
   Write-Host "Computer Name: $computerName"
   Write-Host "Current User: $currentUser"
   Write-Host "Operating System: $($osInfo.Caption)"
   Write-Host "Current Date: $currentDate"
   Write-Host ""
   Write-Host "PROCESS SUMMARY"
   Write-Host "---------------"
   Write-Host "Total Processes: $totalProcesses"
   Write-Host ""
   Write-Host "SERVICE SUMMARY"
   Write-Host "---------------"
   Write-Host "Total Services: $totalServices"
   Write-Host "Running Services: $runningServices"
   Write-Host "Stopped Services: $stoppedServices"
   Write-Host ""
   Write-Host "FIRST 10 PROCESSES (A-Z)"
   Write-Host "-------------------------"
   $allProcesses | Sort-Object ProcessName | Select-Object -First 10 ProcessName, Id | Format-Table -AutoSize
   Write-Host "FIRST 10 SERVICES (A-Z)"
   Write-Host "-------------------------"
   $allServices | Sort-Object DisplayName | Select-Object -First 10 Name, DisplayName, Status | Format-Table -AutoSize
}

do {

    Clear-Host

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

    $choice = Read-Host "`nEnter your menu option"

    switch ($choice)
    {
        "1" {
            Show-SystemIdentity
            Read-Host "`nPress Enter to continue"
        }

        "2" {
            Show-SystemIdentity
            Read-Host "`nPress Enter to continue"
        }

        "3" {
            Show-ProcessMonitor
        }

        "4" {
            Show-ProcessMonitor
        }

        "5" {
            Show-ServiceMonitor
            Read-Host "`nPress Enter to continue"
        }

        "6" {
            Show-ServiceMonitor
            Read-Host "`nPress Enter to continue"
        }

        "7" {
            Show-FolderExplorer
            Read-Host "`nPress Enter to continue"
        }

        "8" {
            Find-FilesByExtension
            Read-Host "`nPress Enter to continue"
        }

        "9" {
            Show-SystemSummary
            Read-Host "`nPress Enter to continue"
        }

        "10" {
            Get-Help
            Read-Host "`nPress Enter to continue"
        }

        "0" {
            Write-Host "`nGoodbye!"
        }

        Default {
            Write-Host "`nInvalid menu option." -ForegroundColor Red
            Read-Host "Press Enter to continue"
        }

    }

} while ($choice -ne "0")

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


Read-Host "Press Enter to return to the menu"
