@echo off
rem Builds omp-usage-tray.exe with the C# compiler that ships with Windows (.NET Framework 4.x),
rem installs it and starts it at every Windows sign-in. Safe to re-run after updates.
setlocal
set "SRC=%~dp0src"
set "DEST=%LOCALAPPDATA%\omp-usage-tray"
set "CSC=%WINDIR%\Microsoft.NET\Framework64\v4.0.30319\csc.exe"
if not exist "%CSC%" set "CSC=%WINDIR%\Microsoft.NET\Framework\v4.0.30319\csc.exe"
if not exist "%CSC%" (
    echo C# compiler from .NET Framework 4.x not found under %WINDIR%\Microsoft.NET.
    exit /b 1
)
for %%I in ("%CSC%") do set "WPF=%%~dpIWPF"

if not exist "%DEST%" mkdir "%DEST%"
taskkill /im omp-usage-tray.exe /f >nul 2>&1

"%CSC%" /nologo /target:winexe /optimize+ /win32manifest:"%SRC%\app.manifest" /out:"%DEST%\omp-usage-tray.exe" ^
    /lib:"%WPF%" /r:System.Windows.Forms.dll /r:System.Drawing.dll /r:System.Web.Extensions.dll ^
    /r:UIAutomationClient.dll /r:UIAutomationTypes.dll /r:WindowsBase.dll "%SRC%\UsageTray.cs" || exit /b 1
copy /y "%SRC%\app.config" "%DEST%\omp-usage-tray.exe.config" >nul || exit /b 1

rem Earlier versions were fed by an omp extension and tracked omp sessions.
del /q "%USERPROFILE%\.omp\agent\extensions\usage-tray.ts" 2>nul
if exist "%DEST%\sessions" rmdir /s /q "%DEST%\sessions"

reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Run" /v omp-usage-tray /t REG_SZ /d "\"%DEST%\omp-usage-tray.exe\"" /f >nul || exit /b 1
start "" "%DEST%\omp-usage-tray.exe"
echo Installed to %DEST%, starts at sign-in.
