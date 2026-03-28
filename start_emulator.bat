@echo off
title Vybraze Dev Launcher

echo ============================================
echo   VYBRAZE DEVELOPMENT ENVIRONMENT LAUNCHER
echo ============================================
echo.
echo Velg hva du vil starte:
echo.
echo --- Android Emulatorer ---
echo 1. Medium_Phone_API_36.1
echo 2. Pixel_5
echo 3. Pixel_5_2
echo.
echo --- Windows App ---
echo 4. React Native Windows
echo.
echo --- Nettlesere ---
echo 5. Edge (Bing)
echo 6. Chrome
echo 7. Opera
echo.
set /p choice=Velg nummer:

echo.

REM --- Android Emulatorer ---
if "%choice%"=="1" (
    cd /d C:\Android\Sdk\emulator
    emulator -avd Medium_Phone_API_36.1 -netdelay none -netspeed full
    exit
)

if "%choice%"=="2" (
    cd /d C:\Android\Sdk\emulator
    emulator -avd Pixel_5 -netdelay none -netspeed full
    exit
)

if "%choice%"=="3" (
    cd /d C:\Android\Sdk\emulator
    emulator -avd Pixel_5_2 -netdelay none -netspeed full
    exit
)

REM --- Windows App ---
if "%choice%"=="4" (
    cd /d C:\VybrazeApp\VybrazeApp
    node "C:\Program Files\nodejs\node_modules\npm\bin\npx-cli.js" react-native run-windows
    exit
)

REM --- Nettlesere ---
if "%choice%"=="5" (
    start "" "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe" https://www.bing.com
    exit
)

if "%choice%"=="6" (
    start "" "C:\Program Files\Google\Chrome\Application\chrome.exe"
    exit
)

if "%choice%"=="7" (
    start "" "C:\Users\%USERNAME%\AppData\Local\Programs\Opera\launcher.exe"
    exit
)

echo Ugyldig valg.
pause
