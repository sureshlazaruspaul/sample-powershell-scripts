# Removes trailing spaces at the end of each line, then collapses runs of
# two or more spaces into a single space in the same file.
# WARNING: This overwrites the file in place, with no backup.
# As with all PowerShell scripts, USE WITH CAUTION

# 1. Settings
# File to clean. Relative to the current directory unless a full path is given.
$InputFile = 'sample.txt'

write-host "removing trailing space.. of file $InputFile"

# 2. Remove trailing spaces from every line
# Get-Content reads each line into an array
$content = Get-Content $InputFile
# TrimEnd() removes spaces at the end of each line, then Set-Content writes the file back
$content | Foreach {$_.TrimEnd()} | Set-Content $InputFile

write-host ""
write-host "Done!"

# 3. Collapse multiple spaces into one
# \s{2,} matches two or more whitespace characters (spaces or tabs) in a row.
# Each run is replaced with a single space, and the result is written back to the file.
# Note: this also reduces leading indentation to one space, and turns tabs into spaces.

# (Get-Content $InputFile) -replace '\s{2,}',' ' | Set-Content $InputFile