$root = Split-Path -Parent $PSScriptRoot
$listFile = Join-Path $root "list_plugins.md"

if (-not (Test-Path $listFile)) {
    Write-Host "[ERR] list_plugins.md not found!" -ForegroundColor Red
    exit 1
}

$content = Get-Content $listFile -Raw
$urls = [regex]::Matches($content, 'https?://[^\s|\)]+\.git') | ForEach-Object { $_.Value } | Select-Object -Unique

if (-not $urls) {
    Write-Host "[WARN] No .git repository URLs found in list_plugins.md" -ForegroundColor Yellow
    exit 0
}

foreach ($url in $urls) {
    $repoName = [System.IO.Path]::GetFileNameWithoutExtension($url)
    $targetDir = Join-Path $root $repoName

    if (Test-Path $targetDir) {
        Write-Host "[SKIP] $repoName already exists" -ForegroundColor Yellow
    } else {
        Write-Host "[CLONE] $repoName..." -ForegroundColor Cyan
        git clone $url $targetDir
    }
}