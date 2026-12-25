# Deletes log files from every folder named "logs" anywhere under a root folder.
# Matches *.log, dated rotated logs (e.g. app.log.2026-12-24), and other *.log.* files.
# WARNING: This deletes files PERMANENTLY, with no confirmation prompt.
# As with all PowerShell scripts, USE WITH CAUTION

# Set your root directory path here. Edit this before running.
$rootDir = "\root\"

# 1. Find every folder named "logs" anywhere under $rootDir.
# -ieq compares names without regard to case, so "Logs" and "LOGS" also match.
# -Force includes hidden folders. -ErrorAction SilentlyContinue skips folders
# that can't be read, without stopping the script.
Get-ChildItem -Path $rootDir -Directory -Recurse -Force -ErrorAction SilentlyContinue |
    Where-Object { $_.Name -ieq "logs" } | ForEach-Object {

        # 2. Inside each logs folder, find log files and delete them.
        # Matches:
        #   *.log               e.g. app.log
        #   *.log.YYYY-MM-DD    e.g. app.log.2026-12-24 (daily rotated logs)
        #   *.log.*             any other name containing ".log." (e.g. app.log.1)
        # -Verbose prints each file as it is deleted.
        Get-ChildItem -Path $_.FullName -File -Force | Where-Object {
            $_.Name -like "*.log" -or
            $_.Name -like "*.log.????-??-??" -or
            $_.Name -like "*.log.*"
        } | Remove-Item -Force -Verbose
    }