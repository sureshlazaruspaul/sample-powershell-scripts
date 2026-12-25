# Lists the 10 largest files under a folder (including subfolders), with their sizes.
# Sizes are shown in GB for files of 1 GB or more, and in MB otherwise.
# This script only reads file information. It does not delete or change anything.
# As with all PowerShell scripts, USE WITH CAUTION

# Folder to search. Edit this before running.
$targetPath = "\root\"

Write-Host "Scanning for the largest files... please wait.`n" -ForegroundColor Yellow

# 1. Get every file under the folder
Get-ChildItem -Path $targetPath -Recurse -File |

    # 2. Sort by size in bytes, largest first
    Sort-Object Length -Descending |

    # 3. Keep only the first 10 (the largest)
    Select-Object -First 10 |

    # 4. Show the file name, plus a Size column built from the byte count
    Select-Object Name, @{Name="Size"; Expression={
        # Use GB for files of 1 GB or more, otherwise MB.
        # 1GB and 1MB are PowerShell built-in byte units.
        if ($_.Length -ge 1GB) {
            "{0:N2} GB" -f ($_.Length / 1GB)
        } else {
            "{0:N2} MB" -f ($_.Length / 1MB)
        }
    }} |

    # 5. Print the results as a table, with columns sized to fit
    Format-Table -AutoSize