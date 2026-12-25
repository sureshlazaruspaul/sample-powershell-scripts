# Set the path to your files
$filePath = "\root\"

# Define month name to number mapping
$monthMap = @{
    'jan' = '01'
    'feb' = '02'
    'mar' = '03'
    'apr' = '04'
    'may' = '05'
    'jun' = '06'
    'jul' = '07'
    'aug' = '08'
    'sep' = '09'
    'oct' = '10'
    'nov' = '11'
    'dec' = '12'
}

# Check if path exists
if (-not (Test-Path $filePath)) {
    Write-Host "Error: Path '$filePath' does not exist!" -ForegroundColor Red
    exit
}

# Get all files in the specified directory
Get-ChildItem -Path $filePath -File | ForEach-Object {
    $oldName = $_.Name
    
    # Extract month (first 3 characters) and day+extension (rest)
    # Updated regex to match 1 or 2 digits: \d{1,2}
    if ($oldName -match '^([a-z]{3})(\d{1,2})(.*)$') {
        $month = $matches[1].ToLower()
        $day = $matches[2].PadLeft(2, '0')  # Pad single digit days with leading zero
        $extension = $matches[3]
        
        # Check if month exists in our map
        if ($monthMap.ContainsKey($month)) {
            $newName = $monthMap[$month] + $day + $extension
            
            # Rename the file
            Rename-Item -Path $_.FullName -NewName $newName
            Write-Host "Renamed: $oldName -> $newName" -ForegroundColor Green
        }
    }
}

Write-Host "`nRenaming complete!" -ForegroundColor Cyan