# Writes the name of every file under a folder (including subfolders) to list.txt,
# skipping .srt subtitle files. The name is written, not the full path.
# Note: list.txt is appended to, so running the script again adds duplicate names.
# As with all PowerShell scripts, USE WITH CAUTION

# Folder to search. Edit this before running.
$folder = '\root\'

# Output file
$Outfile = 'list.txt'

# 1. Get all files under the folder, skipping any folder entries and any .srt files
$list = Get-ChildItem -Path $folder -Recurse |
        Where-Object { $_.PSIsContainer -eq $false -and $_.Extension -ne '.srt' }

# Show how many files were found.
# Note: the label says "images", but the count includes every file type except .srt.
write-host "`nTotal : "$list.Count "images `n"

# 2. Write each file name to list.txt, one name per line.
# -Append adds to the end of the existing file rather than replacing it.
# list.txt is created in the current folder, not in $folder.
ForEach($n in $list){
    $n.Name | Out-File -Append $Outfile
}

# Usage:
# 1. Open this script and set $folder to the folder to list.
# 2. Open PowerShell in the folder where you want list.txt saved, then run:
#    .\exportFileNames.ps1
# 3. Delete any old list.txt first, or the new names will be added to the end of it.