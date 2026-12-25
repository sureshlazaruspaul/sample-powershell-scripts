# Deletes the files and folders listed in delete-list.txt, relative to $targetDir.
# WARNING: This deletes items PERMANENTLY, with no confirmation prompt.
# As with all PowerShell scripts, USE WITH CAUTION

# 1. Settings
# Text file listing one item per line (relative to $targetDir). Relative to the current directory unless a full path is given.
$listPath = "delete-list.txt"
# Folder that the listed items are in. Edit this before running.
$targetDir = "\root\"

# 2. Check that the list file exists before doing anything
if (Test-Path $listPath) {
    # Read every line of the list into an array
    $itemsToDelete = Get-Content $listPath

    foreach ($item in $itemsToDelete) {
        # Remove surrounding spaces and any trailing "/" from the line
        $cleanItem = $item.Trim().TrimEnd('/')

        # Skip blank lines, ".", and ".." so they can't match $targetDir or the folder above it
        if ([string]::IsNullOrWhiteSpace($cleanItem) -or $cleanItem -in @(".", "..")) { continue }

        # Build the full path to the item inside $targetDir
        $fullPath = Join-Path -Path $targetDir -ChildPath $cleanItem

        # 3. Delete the item if it exists, otherwise report that it was not found
        if (Test-Path $fullPath) {
            Write-Host "Deleting: $fullPath" -ForegroundColor Red

            # Deletes for real. -Recurse removes folders and their contents.
            # -Force removes hidden and read-only items.
            # -ErrorAction SilentlyContinue hides any errors, so failed deletions are not reported.
            Remove-Item -Path $fullPath -Recurse -Force -ErrorAction SilentlyContinue
        } else {
            Write-Host "Item not found: $fullPath" -ForegroundColor Yellow
        }
    }
} else {
    # The list file was not found, so nothing was deleted
    Write-Host "Error: $listPath not found." -ForegroundColor Red
}