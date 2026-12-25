# Merges all CSV files in one folder into a single file, merged.csv.
# Note: each file's header row is copied too, so headers repeat in the output.
# As with all PowerShell scripts, USE WITH CAUTION

# 1. Settings
# $frequency is not used anywhere in the script, so it has no effect.
$frequency = ""
# Folder that holds the CSV files to merge. Edit this before running.
$baseDataRoot = "\root\"
# Name of the merged file to create in $baseDataRoot.
$OutputFileName = "merged.csv"
# Full path of the output file.
$OutputFile = Join-Path $baseDataRoot $OutputFileName

# 2. Delete the previous merged file, if any, so the new merge starts clean
if (Test-Path -Path $OutputFile) {
    Write-Host "Removing existing file: $OutputFile" -ForegroundColor Gray
    Remove-Item -Path $OutputFile -Force
}

# 3. Find all CSV files directly in the folder (not in subfolders), sorted by name
$Files = Get-ChildItem -Path $baseDataRoot -Filter "*.csv" | Sort-Object Name

# Stop if no CSV files were found
if ($null -eq $Files -or $Files.Count -eq 0) {
    Write-Warning "No CSV files found in $baseDataRoot"
    Write-Host "Double-check that the files are actually in that folder and not a subfolder." -ForegroundColor Yellow
    return
}

Write-Host "Found $($Files.Count) files. Merging..." -ForegroundColor Cyan

# 4. Append the contents of each file to the output file, one after another
foreach ($File in $Files) {
    Write-Host "Processing: $($File.Name)"
    # Read the file's lines and add them to the end of the output file
    Get-Content $File.FullName | Add-Content $OutputFile
}

Write-Host "Done! Saved to $OutputFile" -ForegroundColor Green