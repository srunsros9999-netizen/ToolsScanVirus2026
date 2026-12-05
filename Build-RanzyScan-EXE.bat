@echo off
title RanZyScan - Automated Executable Builder
cls
echo ==============================================================================
echo       RANZYSCAN - COMPILING STANDALONE EXECUTABLE (.EXE)
echo ==============================================================================
echo.
echo [*] Checking Python & PyInstaller environment...
set PYTHON_EXE=C:\Program Files\WindowsApps\PythonSoftwareFoundation.Python.3.13_3.13.3824.0_x64__qbz5n2kfra8p0\python3.13.exe

if not exist "%PYTHON_EXE%" (
    set PYTHON_EXE=python
)

echo [*] Building RanZyScan.exe (Single Portable Executable)...
"%PYTHON_EXE%" -m PyInstaller --onefile --windowed --noconfirm --icon="ranzyscan_icon.ico" --add-data "ranzyscan_logo_small.png;." --add-data "ranzyscan_icon.ico;." --name "RanZyScan" "ScanVirus.py"

if exist "dist\RanZyScan.exe" (
    copy /Y "dist\RanZyScan.exe" "RanZyScan.exe" >nul
    echo.
    echo ==============================================================================
    echo [SUCCESS] RanZyScan.exe built successfully!
    echo Location: %cd%\RanZyScan.exe
    echo ==============================================================================
) else (
    echo.
    echo [ERROR] Build failed! Check terminal logs above.
)
