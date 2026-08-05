function Show-ProcessMonitor {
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
