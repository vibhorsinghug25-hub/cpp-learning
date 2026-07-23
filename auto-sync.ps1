$folder = Get-Location
$watcher = New-Object System.IO.FileSystemWatcher
$watcher.Path = $folder
$watcher.IncludeSubdirectories = $true
$watcher.EnableRaisingEvents = $true

$action = {
    $path = $Event.SourceEventArgs.FullPath
    
    # STRICT FILTER: Ignore .git directory, auto-sync script, and temporary files
    if ($path -match '\\\.git' -or $path -match 'auto-sync\.ps1' -or $path -match '~\$') {
        return
    }
    
    Write-Host "Change detected in $path. Syncing to GitHub..." -ForegroundColor Green
    
    # Small pause to let VS Code finish writing the file to disk
    Start-Sleep -MilliSeconds 500
    
    git add .
    # Only commit if there are actual unstaged/staged file changes
    git diff-index --quiet HEAD --
    if ($LASTEXITCODE -ne 0) {
        git commit -m "Auto-update from Windows: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
        git push origin main
    }
}

# Unregister any ghost events from previous attempts
Get-EventSubscriber | Unregister-Event

Register-ObjectEvent $watcher 'Changed' -Action $action
Register-ObjectEvent $watcher 'Created' -Action $action
Register-ObjectEvent $watcher 'Deleted' -Action $action

Write-Host "Watching $folder cleanly for changes. Press Ctrl+C to stop." -ForegroundColor Yellow
while ($true) { Start-Sleep -Seconds 1 }