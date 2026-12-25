# Renames all files in a folder to a numbered sequence, such as
# Invoice_001.pdf, Invoice_002.pdf, ... Files are numbered in name order.
# WARNING: Files are renamed in place, with no undo.
# As with all PowerShell scripts, USE WITH CAUTION

# 1. Settings (can be passed as parameters, see the usage example at the bottom)
param(
    # Folder containing the files to rename. Edit this before running.
    [string]$Path        = "\root\",
    # Text added before the number, e.g. "Invoice_"
    [string]$Prefix      = "",
    # Text added after the number, before the file extension, e.g. "_page"
    [string]$Suffix      = "",
    # Number given to the first file
    [int]   $StartNumber = 1,
    # Number of digits to pad with leading zeros: 3 gives 001, 002, ...
    [int]   $PadWidth    = 3
)

# 2. Get the files in the folder (not subfolders), sorted by name.
# To include subfolders, change this to: Get-ChildItem -Path $Path -Recurse -File | ...
$files = Get-ChildItem -Path $Path -File | Sort-Object Name

# Counter for the next number in the sequence
$counter = $StartNumber

# 3. Rename each file in turn
foreach ($file in $files) {
    # Format the number with leading zeros, e.g. 1 becomes "001" when PadWidth is 3
    $number = $counter.ToString("D$PadWidth")

    # Build the new name: prefix + number + suffix + original extension
    $newName = "{0}{1}{2}{3}" -f $Prefix, $number, $Suffix, $file.Extension

    # -LiteralPath treats the path as plain text, so names with [ ] or other special characters work
    Rename-Item -LiteralPath $file.FullName -NewName $newName

    # Move to the next number
    $counter++
}

# Usage example (run from PowerShell, passing parameters):
# .\renameFilesSequentially.ps1 -Path "C:\Images" -Prefix "Invoice_" -Suffix "_page"