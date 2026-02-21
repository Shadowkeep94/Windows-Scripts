@echo off
setlocal enabledelayedexpansion
color 0A

:: Define log file
set LOGFILE="%~dp0Windows_Maintenance_Log.txt"
echo ============================================ > %LOGFILE%
echo Windows System Maintenance Log >> %LOGFILE%
echo Date: %date% %time% >> %LOGFILE%
echo ============================================ >> %LOGFILE%
echo. >> %LOGFILE%

:: Check for administrator privileges
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo ERROR: This script requires administrator privileges.
    echo Please run this script as Administrator.
    echo.
    echo ERROR: Requires administrator privileges. >> %LOGFILE%
    pause
    exit /b 1
)

cls
echo.
echo ============================================
echo     Windows System Maintenance Script
echo ============================================
echo.
echo This script will perform the following tasks:
echo - System image health check and repair
echo - System file verification and repair
echo - Hard drive error checking
echo.
echo Tasks: CheckHealth, ScanHealth, RestoreHealth, SFC, CHKDSK >> %LOGFILE%
pause

:: Step 1: Check system image health
echo.
echo [1/5] Checking system image health...
echo [1/5] Checking system image health... >> %LOGFILE%
echo.
DISM /Online /Cleanup-Image /CheckHealth
if %errorlevel% equ 0 (
    echo System image is healthy.
    echo System image is healthy. >> %LOGFILE%
) else (
    echo Issues found in system image. Check %windir%\Logs\DISM\dism.log for details.
    echo Issues found in system image. >> %LOGFILE%
)
timeout /t 5

:: Step 2: Scan system image for corruption
echo.
echo [2/5] Scanning system image for corruption...
echo [2/5] Scanning system image for corruption... >> %LOGFILE%
echo.
DISM /Online /Cleanup-Image /ScanHealth
if %errorlevel% equ 0 (
    echo System image scan completed successfully.
    echo System image scan completed successfully. >> %LOGFILE%
) else (
    echo System image scan encountered issues. Check %windir%\Logs\DISM\dism.log for details.
    echo System image scan encountered issues. >> %LOGFILE%
)
timeout /t 5

:: Step 3: Repair system image
echo.
echo [3/5] System image repair
echo [3/5] System image repair prompt... >> %LOGFILE%
choice /m "Do you want to repair the Operating System image?"
if %errorlevel% equ 1 (
    echo.
    echo Starting system image repair...
    echo Starting system image repair... >> %LOGFILE%
    DISM /Online /Cleanup-Image /RestoreHealth
    if %errorlevel% equ 0 (
        echo System image repair completed successfully.
        echo System image repair completed successfully. >> %LOGFILE%
    ) else (
        echo System image repair encountered issues. This may require manual intervention.
        echo Check %windir%\Logs\DISM\dism.log for details.
        echo System image repair encountered issues. >> %LOGFILE%
    )
    timeout /t 5
) else (
    echo System image repair skipped.
    echo System image repair skipped. >> %LOGFILE%
)

:: Step 4: Verify and repair system files
echo.
echo [4/5] Verifying and repairing system files...
echo [4/5] Verifying and repairing system files... >> %LOGFILE%
echo.
echo WARNING: This process may take considerable time. Please wait...
echo.
sfc /scannow
if %errorlevel% equ 0 (
    echo System file check completed successfully.
    echo System file check completed successfully. >> %LOGFILE%
) else (
    echo System file check completed with warnings. Check %windir%\Logs\CBS\CBS.log for details.
    echo System file check completed with warnings. >> %LOGFILE%
)
timeout /t 5

:: Step 5: Check hard drive for errors
echo.
echo [5/5] Hard drive error checking
echo [5/5] Hard drive error checking prompt... >> %LOGFILE%
choice /m "Do you want to check the hard drive for errors? (May require restart)"
if %errorlevel% equ 1 (
    echo.
    echo Starting hard drive verification...
    echo Starting hard drive verification... >> %LOGFILE%
    chkdsk C: /f /r
    if %errorlevel% equ 0 (
        echo Hard drive check completed successfully (or scheduled).
        echo Hard drive check completed successfully (or scheduled). >> %LOGFILE%
    ) else (
        echo Hard drive check completed with warnings. Check Event Viewer for details.
        echo Hard drive check completed with warnings. >> %LOGFILE%
    )
    timeout /t 5
) else (
    echo Hard drive check skipped.
    echo Hard drive check skipped. >> %LOGFILE%
)

echo.
echo ============================================
echo Maintenance process completed.
echo Log saved to: %LOGFILE%
echo ============================================
echo.
echo Maintenance process completed. >> %LOGFILE%
pause
