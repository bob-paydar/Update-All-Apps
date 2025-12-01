@echo off
setlocal ENABLEDELAYEDEXPANSION
:: ============================================================
::  Update-All-Apps.bat
::  Updates Windows (trigger), winget apps, and refreshes Store
::  Designed for Windows 11
::  Programmer: Bob Paydar
:: ============================================================

:: --- Admin check ---
>nul 2>&1 "%SYSTEMROOT%\system32\cacls.exe" "%SYSTEMROOT%\system32\config\system"
if not "%errorlevel%"=="0" (
    echo.
    echo This script must be run as Administrator.
    echo Right-click this .bat file and choose "Run as administrator".
    echo.
    pause
    exit /b 1
)

echo.
echo ============================================================
echo   Starting system and application update
echo   Programmer: Bob Paydar
echo   Version: 1.6 (Updated Win11)
echo ============================================================
echo.

:: ------------------------------------------------------------
:: [1/3] Trigger Windows Update (simple, no fancy modules)
:: ------------------------------------------------------------
echo [1/3] Triggering Windows Update scan and install...
echo   (Some updates may only install after a reboot.)
echo.

:: These commands are undocumented but commonly used on Win 10/11
:: They won't always show output, but they poke the Windows Update service.
UsoClient StartScan >nul 2>&1
UsoClient StartDownload >nul 2>&1
UsoClient StartInstall >nul 2>&1

echo Windows Update triggered (if supported by this build).
echo.

:: ------------------------------------------------------------
:: [2/3] Update apps via winget
:: ------------------------------------------------------------
echo [2/3] Updating apps via winget...
echo.

where winget >nul 2>&1
if errorlevel 1 goto NoWinget

:DoWinget
echo winget found. Listing available upgrades:
echo -----------------------------------------
winget upgrade
echo.

echo Upgrading all applicable packages via winget...
echo (This may take a while depending on how many apps you have.)
echo.
winget upgrade --all --include-unknown --accept-source-agreements --accept-package-agreements

echo.
echo winget upgrade finished. Some apps may need a restart.
echo.
goto AfterWinget

:NoWinget
echo winget is NOT installed or not in PATH.
echo Skipping winget app updates.
echo.

:AfterWinget

:: ------------------------------------------------------------
:: [3/3] Refresh Microsoft Store apps (lightweight)
:: ------------------------------------------------------------
echo [3/3] Refreshing Microsoft Store apps (cache reset)...
echo.

:: Reset Store cache (often nudges updates)
wsreset.exe

echo.
echo ============================================================
echo   Update script finished.
echo   - Windows Update was triggered.
echo   - winget apps were updated (if winget is available).
echo   - Microsoft Store cache was reset.
echo.
echo   Some updates may complete only after a reboot.
echo ============================================================
echo.
echo Press any key to Exit.
pause>NULL
endlocal
