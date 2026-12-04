# Sync all Git repositories in the parent directory
$root = Split-Path -Parent $PSScriptRoot

Get-ChildItem -Path $root -Directory | ForEach-Object {
    $repoPath = $_.FullName
    $gitDir = Join-Path $repoPath ".git"

    if (Test-Path $gitDir -PathType Container) {
        Write-Host "=== Updating: $($_.Name) ===" -ForegroundColor Cyan

        git -C $repoPath fetch --all --prune
        if ($LASTEXITCODE -ne 0) {
            Write-Host "[FAIL] $($_.Name): fetch failed" -ForegroundColor Red
            return
        }

        $status = git -C $repoPath status --porcelain
        if ($status) {
            Write-Host "[WARN] $($_.Name): uncommitted changes found, skipping pull" -ForegroundColor Yellow
            return
        }

        git -C $repoPath pull --ff-only
        if ($LASTEXITCODE -eq 0) {
            Write-Host "[OK]   $($_.Name): updated" -ForegroundColor Green
        } else {
            Write-Host "[FAIL] $($_.Name): fast-forward pull failed" -ForegroundColor Red
        }
    }
}