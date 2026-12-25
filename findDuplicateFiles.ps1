$targetPath = "\root\"

# 1. Gather all files first so we can count them for the progress bar
Write-Host "Gathering file list... please wait." -ForegroundColor Yellow
$files = Get-ChildItem -Path $targetPath -Recurse -File
$totalFiles = $files.Count
$counter = 0
$fileHashes = @()

# 2. Loop through files and display the progress bar
foreach ($file in $files) {
    $counter++
    $percent = [Math]::Round(($counter / $totalFiles) * 100)
    
    # Update the visual progress bar at the top of the terminal
    Write-Progress -Activity "Calculating File Hashes" `
                   -Status "Processing file $counter of $totalFiles ($percent%)" `
                   -PercentComplete $percent `
                   -CurrentOperation $file.Name

    # Safely get the file hash (skips files that might be locked or unreadable)
    try {
        $fileHashes += Get-FileHash -Path $file.FullName -Algorithm MD5
    } catch {
        # Optional: uncomment the line below if you want to see if any files failed to read
        # Write-Warning "Could not read: $($file.FullName)"
    }
}

# Complete the progress bar so it disappears when done
Write-Progress -Activity "Calculating File Hashes" -Completed

# 3. Group and display the duplicates
Write-Host "`nAnalyzing hashes for duplicates..." -ForegroundColor Yellow

$fileHashes | 
    Group-Object -Property Hash | 
    Where-Object { $_.Count -gt 1 } | 
    ForEach-Object { 
        Write-Host "`n[Duplicate Found] Hash: $($_.Name)" -ForegroundColor Cyan
        $_.Group | Select-Object Path | Format-Table -HideTableHeaders
    }