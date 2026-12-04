@echo off
setlocal enabledelayedexpansion

pushd "%~dp0.."

for /d %%D in (*) do (
    if exist "%%~fD\.git\" (
        call :sync_repo "%%~fD" "%%~nxD"
    )
)

popd
pause
exit /b

:sync_repo
set "repo_path=%~1"
set "repo_name=%~2"

echo === Updating: %repo_name% ===

git -C "%repo_path%" fetch --all --prune
if errorlevel 1 (
    echo [FAIL] %repo_name%: fetch failed
    exit /b 1
)

set "dirty="
for /f "delims=" %%S in ('git -C "%repo_path%" status --porcelain') do set "dirty=1"

if defined dirty (
    echo [WARN] %repo_name%: uncommitted changes found, skipping pull
    exit /b 0
)

git -C "%repo_path%" pull --ff-only
if errorlevel 1 (
    echo [FAIL] %repo_name%: fast-forward pull failed
) else (
    echo [OK]   %repo_name%: updated
)
exit /b 0