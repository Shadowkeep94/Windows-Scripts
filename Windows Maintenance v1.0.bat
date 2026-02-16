@echo off
setlocal enabledelayedexpansion
color 0A

:: Check for administrator privileges
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo ERROR: This script requires administrator privileges.
    echo Please run this script as Administrator.
    echo.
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
pause

:: Step 1: Check system image health
echo.
echo [1/5] Checking system image health...
echo.
DISM /Online /Cleanup-Image /CheckHealth
if %errorlevel% equ 0 (
    echo System image is healthy.
) else (
    echo Issues found in system image.
)
timeout /t 5

:: Step 2: Scan system image for corruption
echo.
echo [2/5] Scanning system image for corruption...
echo.
DISM /Online /Cleanup-Image /ScanHealth
if %errorlevel% equ 0 (
    echo System image scan completed successfully.
) else (
    echo System image scan encountered issues.
)
timeout /t 5

:: Step 3: Repair system image
echo.
echo [3/5] System image repair
choice /m "Do you want to repair the Operating System image?"
if %errorlevel% equ 1 (
    echo.
    echo Starting system image repair...
    DISM /Online /Cleanup-Image /RestoreHealth
    if %errorlevel% equ 0 (
        echo System image repair completed successfully.
    ) else (
        echo System image repair encountered issues. This may require manual intervention.
    )
    timeout /t 5
) else (
    echo System image repair skipped.
)

:: Step 4: Verify and repair system files
echo.
echo [4/5] Verifying and repairing system files...
echo.
echo WARNING: This process may take considerable time. Please wait...
echo.
sfc /scannow
if %errorlevel% equ 0 (
    echo System file check completed successfully.
) else (
    echo System file check completed with warnings. Check log for details.
)
timeout /t 5

:: Step 5: Check hard drive for errors
echo.
echo [5/5] Hard drive error checking
choice /m "Do you want to check the hard drive for errors? (May require restart)"
if %errorlevel% equ 1 (
    echo.
    echo Starting hard drive verification...
    chkdsk C: /f /r
    if %errorlevel% equ 0 (
        echo Hard drive check completed successfully.
    ) else (
        echo Hard drive check completed with warnings. Check log for details.
    )
    timeout /t 5
) else (
    echo Hard drive check skipped.
)

echo.
echo ============================================
echo Maintenance process completed.
echo ============================================
echo.
pause