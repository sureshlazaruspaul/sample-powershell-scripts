# Makes N copies of one file, named 1.ext, 2.ext, ... 40.ext.
# Works with any file extension (.Rmd, .txt, .csv, .docx, etc.).
# Existing files with the same names are overwritten.
# As with all powershell scripts, USE WITH CAUTION

# 1. Settings
# File to copy. Edit this before running.
$SourceFile = "sample.Rmd"
# Folder where the copies are saved. "." means the current folder.
$OutputDir = "."
# Number of copies to make (1 through 40)
$NumArray = (1..40)

# 2. Check that the source file exists before copying
if (-not (Test-Path -Path $SourceFile -PathType Leaf)) {
    Write-Error "Error: Source file '$SourceFile' does not exist."
    exit
}

# 3. Read the extension from the source file (e.g. ".Rmd"), so it matches any file type
$Extension = [System.IO.Path]::GetExtension($SourceFile)

# 4. Copy the file once for each number, naming each copy "<number><extension>"
ForEach ($number in $NumArray) {
    Copy-Item -Path $SourceFile -Destination (Join-Path $OutputDir "$number$Extension")
}