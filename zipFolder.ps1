# Compress-Archive -Path "C:\path\to\folder\*" -DestinationPath "C:\path\to\folder.zip" -Force
# --- CONFIGURATION ---
$SourceFolder = "\root\dir"
$DestinationZip = "\root\dir.zip"
# ---------------------

# 1. Check if the source folder actually exists
if (-not (Test-Path -Path $SourceFolder -PathType Container)) {
    Write-Error "Error: Source folder '$SourceFolder' does not exist."
    exit
}

# 2. Ensure the destination directory exists
$DestinationDir = Split-Path -Path $DestinationZip -Parent
if (-not (Test-Path -Path $DestinationDir -PathType Container)) {
    Write-Warning "Destination directory doesn't exist. Creating it now: $DestinationDir"
    New-Item -ItemType Directory -Path $DestinationDir -Force | Out-Null
}

# 3. Handle existing ZIP conflict safely
if (Test-Path -Path $DestinationZip) {
    # Choice A: Safely rename the old zip to avoid overwriting (Recommended)
    $Timestamp = (Get-Date).ToString("yyyyMMdd_HHmmss")
    $BackupZip = $DestinationZip -replace '\.zip$', "_backup_$Timestamp.zip"
    Write-Warning "Zip file already exists. Renaming old file to: $(Split-Path $BackupZip -Leaf)"
    Rename-Item -Path $DestinationZip -NewName (Split-Path $BackupZip -Leaf)
    
    # Choice B: If you prefer to just overwrite it instead, uncomment the line below:
    # Remove-Item -Path $DestinationZip -Force
}

# 4. Perform the compression
try {
    Write-Host "Zipping '$SourceFolder' to '$DestinationZip'..." -ForegroundColor Cyan
    
    # Uses .NET compression for maximum reliability across PowerShell versions
    Compress-Archive -Path $SourceFolder -DestinationPath $DestinationZip -ErrorAction Stop
    
    Write-Host "Success! Folder zipped safely." -ForegroundColor Green
}
catch {
    Write-Error "An error occurred during compression: $_"
}