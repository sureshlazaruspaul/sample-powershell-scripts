# sample-powershell-scripts
## As with all powershell scripts, USE WITH CAUTION

Some powershell scripts for text data-mining/cleaning applications

-   Duplicate one file into N numbered copies (1.ext, 2.ext, ...), works with any file type - click [here](https://raw.githubusercontent.com/sureshlazaruspaul/sample-powershell-scripts/main/duplicateFiles.ps1)
-   Merge multiple text files into one file - click [here](https://raw.githubusercontent.com/sureshlazaruspaul/sample-powershell-scripts/main/mergeAllTxtFiles.ps1)
-   Zip a folder into a ZIP file, renaming any existing ZIP to a timestamped backup first - click [here](https://raw.githubusercontent.com/sureshlazaruspaul/sample-powershell-scripts/main/zipFolder.ps1)
    > Edit the `$SourceFolder` and `$DestinationZip` values before running.
-   Rename files whose names start with a month abbreviation (e.g. `jan5.txt`) to a numeric month and day (e.g. `0105.txt`) - click [here](https://raw.githubusercontent.com/sureshlazaruspaul/sample-powershell-scripts/main/renameMonthToNumber.ps1)
    > Edit `$filePath` in the script before running. Files are renamed in place, so back them up first. Files that don't match the pattern are skipped.
-   Merge all CSV files in a folder into one `merged.csv` file - click [here](https://raw.githubusercontent.com/sureshlazaruspaul/sample-powershell-scripts/main/mergeCsvFiles.ps1)
-   Delete the files and folders listed in a text file (one per line, relative to a target folder) - click [here](https://raw.githubusercontent.com/sureshlazaruspaul/sample-powershell-scripts/main/deleteListedItems.ps1)
    > **Warning:** This script permanently deletes items with no confirmation prompt. Back up the target folder first and check the list carefully.
-   Delete all empty folders inside a folder, including folders that become empty after their subfolders are removed - click [here](https://raw.githubusercontent.com/sureshlazaruspaul/sample-powershell-scripts/main/removeEmptyFolders.ps1)
    > **Warning:** This permanently deletes folders with no confirmation prompt. Edit the folder path in the script before running.
-   Remove trailing spaces and collapse runs of spaces into one in a text file - click [here](https://raw.githubusercontent.com/sureshlazaruspaul/sample-powershell-scripts/main/removeExtraSpaces.ps1)
    > **Warning:** This overwrites the file in place with no backup. Back up the file first.
-   Rename all files in a folder to a numbered sequence (e.g. `Invoice_001.pdf`, `Invoice_002.pdf`), with optional prefix and suffix - click [here](https://raw.githubusercontent.com/sureshlazaruspaul/sample-powershell-scripts/main/renameFilesSequentially.ps1)
    > **Warning:** Files are renamed in place with no undo. Back up the folder first. Usage example is in the script comments.
-   Delete log files (`*.log`, and rotated logs like `*.log.2026-12-24` or `*.log.1`) from every `logs` folder under a root folder - click [here](https://raw.githubusercontent.com/sureshlazaruspaul/sample-powershell-scripts/main/deleteLogFiles.ps1)
    > **Warning:** This permanently deletes files with no confirmation prompt. Edit the root folder in the script before running.
-   Find duplicate files in a folder tree by comparing MD5 hashes, and list each group of identical files - click [here](https://raw.githubusercontent.com/sureshlazaruspaul/sample-powershell-scripts/main/findDuplicateFiles.ps1)
-   List the 10 largest files in a folder tree, with their sizes in MB or GB - click [here](https://raw.githubusercontent.com/sureshlazaruspaul/sample-powershell-scripts/main/findLargestFiles.ps1)
-   Export the names of all files in a folder tree (except `.srt` subtitle files) to a `list.txt` file - click [here](https://raw.githubusercontent.com/sureshlazaruspaul/sample-powershell-scripts/main/exportFileNames.ps1)
    > **Note:** Each run adds to `list.txt` rather than replacing it. Delete the old `list.txt` before running again.