@echo off
rem Stops the widget and removes it, its sign-in entry and its data directory.
setlocal
taskkill /im omp-usage-tray.exe /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Run" /v omp-usage-tray /f >nul 2>&1
if exist "%LOCALAPPDATA%\omp-usage-tray" rmdir /s /q "%LOCALAPPDATA%\omp-usage-tray"
echo Removed.
