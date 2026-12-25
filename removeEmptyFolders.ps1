# Deletes all empty folders inside a folder, including folders that become empty
# after their empty subfolders are removed.
# WARNING: This deletes folders PERMANENTLY, with no confirmation prompt.
# As with all PowerShell scripts, USE WITH CAUTION

# 1. Get every folder under the target folder (the target folder itself is not included)
Get-ChildItem -Path "\root\" -Recurse -Directory |

    # 2. Sort deepest-first (longest path first), so subfolders are checked
    #    and deleted before the folders that contain them
    Sort-Object -Property {$_.FullName.Length} -Descending |

    # 3. Keep only folders with no items inside. -Force also counts hidden
    #    items, so a folder holding only hidden files is not treated as empty.
    Where-Object { (Get-ChildItem -Path $_.FullName -Force).Count -eq 0 } |

    # 4. Delete each empty folder
    Remove-Item -Force