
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
$currentDate = Get-Date
$operatingSystem = Get-ComputerInfo | Select-Object -ExpandProperty WindowsProductName
$architecture = (Get-CimInstance Win32_OperatingSystem).OSArchitecture
$lastBoot = (Get-CimInstance Win32_OperatingSystem).LastBootUpTime

Write-Host ""
Write-Host "=========================================="
Write-Host "        COMPUTER INFORMATION"
Write-Host "=========================================="
Write-Host "Computer Name     : $computerName"
Write-Host "Current User      : $currentUser"
Write-Host "Current Date      : $currentDate"
Write-Host "Operating System  : $operatingSystem"
Write-Host "Architecture      : $architecture"
Write-Host "Last Boot Time    : $lastBoot"
Write-Host "=========================================="
}

function Show-ProcessMonitor
{

}

function Show-ServiceMonitor
{

}

function Show-FolderExplorer
{

}

function Find-FilesByExtension
{

}

function Show-SystemSummary
{
$computerName = $env:COMPUTERNAME
$currentUser = $env:USERNAME
$currentDate = Get-Date
$operatingSystem = Get-ComputerInfo | Select-Object -ExpandProperty WindowsProductName

$totalProcesses = (Get-Process).Count
$totalServices = (Get-Service).Count
$runningServices = (Get-Service | Where-Object {$_.Status -eq "Running"}).Count
$stoppedServices = (Get-Service | Where-Object {$_.Status -eq "Stopped"}).Count

Write-Host ""
Write-Host "========================================"
Write-Host "          SYSTEM SUMMARY"
Write-Host "========================================"

Write-Host ""
Write-Host "GENERAL INFORMATION"
Write-Host "-------------------"
Write-Host "Computer Name : $computerName"
Write-Host "Current User  : $currentUser"
Write-Host "Current Date  : $currentDate"
Write-Host "Operating System : $operatingSystem"

Write-Host ""
Write-Host "PROCESS SUMMARY"
Write-Host "-------------------"
Write-Host "Total Processes : $totalProcesses"

Get-Process |
Sort-Object ProcessName |
Select-Object -First 10 ProcessName, Id |
Format-Table

Write-Host ""
Write-Host "SERVICE SUMMARY"
Write-Host "-------------------"
Write-Host "Total Services   : $totalServices"
Write-Host "Running Services : $runningServices"
Write-Host "Stopped Services : $stoppedServices"

Get-Service |
Sort-Object Name |
Select-Object -First 10 Name, Status |
Format-Table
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
